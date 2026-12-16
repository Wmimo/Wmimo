#!/usr/bin/env bash
# ==============================================================================
# Wmimo Android Tun2Socks Setup Script
# Downloads the official lightweight hev-socks5-tunnel.aar (~600 KB multi-ABI)
# into android/app/libs/hev-socks5-tunnel.aar so WmimoVpnService forwards all
# Android TUN TCP/UDP/DNS traffic to Mihomo's local mixed-port (127.0.0.1).
# ==============================================================================

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
OUTPUT_DIR="${ROOT_DIR}/android/app/libs"
AAR_PATH="${OUTPUT_DIR}/hev-socks5-tunnel.aar"

mkdir -p "${OUTPUT_DIR}"

echo "=== Downloading official hev-socks5-tunnel.aar ==="
DOWNLOAD_URL="https://github.com/heiher/hev-socks5-tunnel/releases/latest/download/hev-socks5-tunnel.aar"
TMP_AAR="${AAR_PATH}.tmp"

rm -f "${TMP_AAR}"
curl -fsSL --retry 3 --retry-delay 2 -o "${TMP_AAR}" "${DOWNLOAD_URL}"

# Verify it is a valid ZIP/AAR archive containing libhev-socks5-tunnel.so
python3 - "${TMP_AAR}" << 'PY'
import sys, zipfile
path = sys.argv[1]
with zipfile.ZipFile(path, 'r') as zf:
    names = zf.namelist()
    has_so = any(n.endswith('libhev-socks5-tunnel.so') for n in names)
    has_jar = 'classes.jar' in names
    if not (has_so and has_jar):
        raise SystemExit(f"Invalid hev-socks5-tunnel.aar: has_so={has_so}, has_jar={has_jar}")
    print(f"Verified AAR ({len(names)} entries): {[n for n in names if n.endswith('.so') or n == 'classes.jar']}")
PY

mv -f "${TMP_AAR}" "${AAR_PATH}"
ls -lh "${AAR_PATH}"
