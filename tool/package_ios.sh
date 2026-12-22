#!/usr/bin/env bash
# ==============================================================================
# Wmimo iOS Packaging Script
# Packages Runner.app (including wmimoService.appex) into .ipa for TrollStore & Sideload
# ==============================================================================
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
DIST_DIR="${ROOT_DIR}/dist"

cd "${ROOT_DIR}"

# 1. Determine Tag and Version
TAG="${1:-${TAG:-}}"
if [ -z "$TAG" ] || [ "$TAG" = "main" ]; then
  if [ -f "pubspec.yaml" ]; then
    PUBSPEC_VER=$(grep '^version:' pubspec.yaml | sed 's/version: //' | cut -d'+' -f1 | tr -d ' \r\n')
    PUBSPEC_BUILD=$(grep '^version:' pubspec.yaml | sed 's/version: //' | cut -d'+' -f2 | tr -d ' \r\n')
    if [ -n "$PUBSPEC_BUILD" ]; then
      TAG="v${PUBSPEC_VER}.${PUBSPEC_BUILD}"
    else
      TAG="v${PUBSPEC_VER}"
    fi
  else
    echo "Error: pubspec.yaml not found and no TAG specified." >&2
    exit 1
  fi
fi

if [[ "$TAG" != v* ]]; then
  TAG="v$TAG"
fi

RAW_VERSION="${TAG#v}"
if [ -z "$RAW_VERSION" ] || [ "$RAW_VERSION" = "v" ]; then
  echo "Error: Invalid TAG '$TAG'" >&2
  exit 1
fi

echo "======================================================================"
echo " Packaging Wmimo iOS IPA"
echo " Tag: $TAG"
echo "======================================================================"

mkdir -p "${DIST_DIR}"

# 2. Locate built application bundle (.app)
CANDIDATE_APP_DIRS=(
  "${ROOT_DIR}/build/ios/iphoneos/Wmimo.app"
  "${ROOT_DIR}/build/ios/iphoneos/Runner.app"
  "${ROOT_DIR}/build/ios/Release-iphoneos/Wmimo.app"
  "${ROOT_DIR}/build/ios/Release-iphoneos/Runner.app"
  "${ROOT_DIR}/build/ios/archive/Runner.xcarchive/Products/Applications/Wmimo.app"
  "${ROOT_DIR}/build/ios/archive/Runner.xcarchive/Products/Applications/Runner.app"
)

APP_PATH=""
for p in "${CANDIDATE_APP_DIRS[@]}"; do
  if [ -d "$p" ]; then
    APP_PATH="$p"
    break
  fi
done

if [ -z "$APP_PATH" ]; then
  # Dynamic fallback: find any .app bundle inside build/ios
  APP_PATH=$(find "${ROOT_DIR}/build/ios" -type d -name "*.app" -not -path "*/PlugIns/*" -not -path "*/Frameworks/*" 2>/dev/null | grep -E "Release|iphoneos" | head -n 1 || true)
fi

if [ -z "$APP_PATH" ]; then
  APP_PATH=$(find "${ROOT_DIR}/build" -type d -name "*.app" -not -path "*/PlugIns/*" -not -path "*/Frameworks/*" 2>/dev/null | head -n 1 || true)
fi

if [ -z "$APP_PATH" ]; then
  echo "[ERROR] Could not find built iOS application bundle (.app)."
  echo "Checked locations:"
  for p in "${CANDIDATE_APP_DIRS[@]}"; do
    echo "  - $p"
  done
  echo "Available directories under build/ios:"
  ls -la "${ROOT_DIR}/build/ios" 2>/dev/null || true
  echo "Please run 'flutter build ios --release --no-codesign' before running this script."
  exit 1
fi

echo "Using iOS app bundle: $APP_PATH"

# 3. Verify embedded VPN NetworkExtension and Widgets
if [ -d "${APP_PATH}/PlugIns/wmimoService.appex" ]; then
  echo "  [OK] Found embedded VPN extension: PlugIns/wmimoService.appex"
else
  echo "  [WARNING] PlugIns/wmimoService.appex not found in ${APP_PATH}. VPN may require manual configuration."
fi

if [ -d "${APP_PATH}/PlugIns/wmimoWidgetExtension.appex" ]; then
  echo "  [OK] Found embedded Widget extension: PlugIns/wmimoWidgetExtension.appex"
fi

# 4. Clean quarantine and sanitize attributes
if command -v xattr >/dev/null 2>&1; then
  xattr -cr "$APP_PATH" 2>/dev/null || true
fi

IPA_NAME="Wmimo-iOS-universal-${TAG}.ipa"
PAYLOAD_DIR="${ROOT_DIR}/build/ios/Payload"

rm -rf "${PAYLOAD_DIR}"
mkdir -p "${PAYLOAD_DIR}"

echo "Preparing Payload directory..."
cp -R "${APP_PATH}" "${PAYLOAD_DIR}/"

APP_BUNDLE_NAME="$(basename "${APP_PATH}")"
PAYLOAD_APP="${PAYLOAD_DIR}/${APP_BUNDLE_NAME}"

# 5. Ad-hoc sign frameworks, extensions, and main app with entitlements
# Required for TrollStore (iOS 14-17) so NEPacketTunnelProvider & App Group
# entitlements are actually embedded in the Mach-O binaries when built with
# `flutter build ios --release --no-codesign`. Resigners (enterprise/paid cert)
# will cleanly replace this ad-hoc signature.
if command -v codesign >/dev/null 2>&1; then
  echo "Embedding entitlements via ad-hoc codesign (TrollStore-ready)..."
  ENT_TMP_DIR="${ROOT_DIR}/build/ios/.entitlements_tmp"
  rm -rf "${ENT_TMP_DIR}"
  mkdir -p "${ENT_TMP_DIR}"

  sanitize_entitlements() {
    local src="$1"
    local dst="$2"
    # Strip optional UTF-8 BOM and expand $(AppIdentifierPrefix) placeholder
    python3 -c '
import sys
with open(sys.argv[1], "rb") as f:
    raw = f.read()
if raw.startswith(b"\xef\xbb\xbf"):
    raw = raw[3:]
text = raw.decode("utf-8").replace("$(AppIdentifierPrefix)", "")
with open(sys.argv[2], "w", encoding="utf-8", newline="\n") as f:
    f.write(text)
' "$src" "$dst"
  }

  # 5a. Sign embedded frameworks and dylibs first
  if [ -d "${PAYLOAD_APP}/Frameworks" ]; then
    find "${PAYLOAD_APP}/Frameworks" -maxdepth 2 \( -name "*.framework" -o -name "*.dylib" \) | while read -r fw; do
      codesign --force --sign - --timestamp=none "$fw" >/dev/null 2>&1 || true
    done
  fi

  # 5b. Sign VPN NetworkExtension (wmimoService.appex) with packet-tunnel-provider entitlement
  if [ -d "${PAYLOAD_APP}/PlugIns/wmimoService.appex" ] && [ -f "${ROOT_DIR}/ios/wmimoService/wmimoService.entitlements" ]; then
    sanitize_entitlements "${ROOT_DIR}/ios/wmimoService/wmimoService.entitlements" "${ENT_TMP_DIR}/wmimoService.entitlements"
    codesign --force --sign - --timestamp=none \
      --entitlements "${ENT_TMP_DIR}/wmimoService.entitlements" \
      "${PAYLOAD_APP}/PlugIns/wmimoService.appex"
    echo "  [OK] Signed PlugIns/wmimoService.appex with NetworkExtension entitlements"
  fi

  # 5c. Sign Widget extension if present
  if [ -d "${PAYLOAD_APP}/PlugIns/wmimoWidgetExtension.appex" ] && [ -f "${ROOT_DIR}/ios/wmimoWidgetExtension.entitlements" ]; then
    sanitize_entitlements "${ROOT_DIR}/ios/wmimoWidgetExtension.entitlements" "${ENT_TMP_DIR}/wmimoWidgetExtension.entitlements"
    codesign --force --sign - --timestamp=none \
      --entitlements "${ENT_TMP_DIR}/wmimoWidgetExtension.entitlements" \
      "${PAYLOAD_APP}/PlugIns/wmimoWidgetExtension.appex"
    echo "  [OK] Signed PlugIns/wmimoWidgetExtension.appex with Widget entitlements"
  fi

  # 5d. Sign main app bundle with Runner entitlements
  if [ -f "${ROOT_DIR}/ios/Runner/Runner.entitlements" ]; then
    sanitize_entitlements "${ROOT_DIR}/ios/Runner/Runner.entitlements" "${ENT_TMP_DIR}/Runner.entitlements"
    codesign --force --sign - --timestamp=none \
      --entitlements "${ENT_TMP_DIR}/Runner.entitlements" \
      "${PAYLOAD_APP}"
    echo "  [OK] Signed ${APP_BUNDLE_NAME} with Runner entitlements"
  fi

  rm -rf "${ENT_TMP_DIR}"
else
  echo "  [WARNING] codesign not found; skipping ad-hoc entitlement embedding."
fi

cd "${ROOT_DIR}/build/ios"
echo "Creating IPA archive: ${DIST_DIR}/${IPA_NAME}..."
rm -f "${DIST_DIR}/${IPA_NAME}"
zip -r -y "${DIST_DIR}/${IPA_NAME}" Payload >/dev/null

rm -rf "${PAYLOAD_DIR}"
cd "${ROOT_DIR}"

if [ -f "${DIST_DIR}/${IPA_NAME}" ]; then
  echo "======================================================================"
  echo " [SUCCESS] iOS IPA Package created:"
  ls -lh "${DIST_DIR}/${IPA_NAME}"
  echo " Compatible with TrollStore, AltStore, Sideloadly, and enterprise signing."
  echo "======================================================================"
else
  echo "[ERROR] Failed to create ${DIST_DIR}/${IPA_NAME}."
  exit 1
fi
