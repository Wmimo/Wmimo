#!/usr/bin/env bash
# ==============================================================================
# Wmimo Android Core Build Script
# Builds android/app/libs/libclash.aar via gomobile bind (Mihomo + gVisor TUN)
# ==============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
OUTPUT_DIR="${ROOT_DIR}/android/app/libs"
BUILD_TMP_DIR="${ROOT_DIR}/build/android_core_tmp"
ANDROID_TARGETS="${ANDROID_CORE_TARGETS:-android/arm64,android/arm,android/amd64}"

MIHOMO_TAG="v1.19.35"
MIHOMO_REPO="https://github.com/MetaCubeX/mihomo.git"

echo "=== [1/5] Checking Build Environment ==="
command -v go >/dev/null 2>&1 || { echo >&2 "[ERROR] Go is required but not installed. Aborting."; exit 1; }
command -v git >/dev/null 2>&1 || { echo >&2 "[ERROR] Git is required but not installed. Aborting."; exit 1; }

if [ -z "${ANDROID_HOME:-}" ] && [ -n "${ANDROID_SDK_ROOT:-}" ]; then
    export ANDROID_HOME="${ANDROID_SDK_ROOT}"
fi
if [ -z "${ANDROID_HOME:-}" ]; then
    echo >&2 "[ERROR] ANDROID_HOME / ANDROID_SDK_ROOT is not set."
    exit 1
fi
if [ -z "${ANDROID_NDK_HOME:-}" ]; then
    if [ -d "${ANDROID_HOME}/ndk" ]; then
        LATEST_NDK="$(ls -1 "${ANDROID_HOME}/ndk" | sort -V | tail -n 1)"
        if [ -n "${LATEST_NDK}" ]; then
            export ANDROID_NDK_HOME="${ANDROID_HOME}/ndk/${LATEST_NDK}"
        fi
    fi
fi
echo "ANDROID_HOME=${ANDROID_HOME}"
echo "ANDROID_NDK_HOME=${ANDROID_NDK_HOME:-<auto>}"

mkdir -p "${OUTPUT_DIR}"
mkdir -p "${BUILD_TMP_DIR}"

echo "=== [2/5] Installing and Initializing gomobile ==="
go install golang.org/x/mobile/cmd/gomobile@latest
go install golang.org/x/mobile/cmd/gobind@latest
export PATH="$(go env GOPATH)/bin:${PATH}"
gomobile init

echo "=== [3/5] Fetching Mihomo Source (${MIHOMO_TAG}) ==="
if [ ! -d "${BUILD_TMP_DIR}/mihomo" ]; then
    git clone --depth 1 --branch "${MIHOMO_TAG}" "${MIHOMO_REPO}" "${BUILD_TMP_DIR}/mihomo"
else
    echo "Using existing clone at ${BUILD_TMP_DIR}/mihomo"
fi

cd "${BUILD_TMP_DIR}/mihomo"

mkdir -p "${BUILD_TMP_DIR}/mihomo/libclash"
cp "${ROOT_DIR}/tool/android_bridge/libclash.go" "${BUILD_TMP_DIR}/mihomo/libclash/libclash.go"

echo "=== [3.5/5] Registering golang.org/x/mobile in Go module ==="
go get -tool golang.org/x/mobile/cmd/gobind@latest || go get golang.org/x/mobile/bind@latest
go get golang.org/x/mobile/bind@latest

echo "=== [4/5] Building libclash.aar via gomobile bind (${ANDROID_TARGETS}) ==="
rm -f "${OUTPUT_DIR}/libclash.aar" "${OUTPUT_DIR}/libclash-sources.jar"
gomobile bind \
    -target="${ANDROID_TARGETS}" \
    -androidapi=26 \
    -tags="with_gvisor" \
    -ldflags="-s -w" \
    -o "${OUTPUT_DIR}/libclash.aar" \
    ./libclash

echo "=== [5/5] Build Completed Successfully ==="
ls -lh "${OUTPUT_DIR}/libclash.aar"
