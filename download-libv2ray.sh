#!/usr/bin/env bash
set -euo pipefail

VERSION="${1:-v0.0.1}"
URL="https://github.com/abc15018045126/AndroidLibXrayLite-rs/releases/download/${VERSION}/libv2ray.aar"
DEST_DIR="$(cd "$(dirname "$0")" && pwd)/v2rayNG-2.3.15/V2rayNG/app/libs"
DEST_FILE="${DEST_DIR}/libv2ray.aar"

mkdir -p "${DEST_DIR}"
echo "Downloading ${URL} -> ${DEST_FILE} ..."
curl -fL "${URL}" -o "${DEST_FILE}"
ls -lh "${DEST_FILE}"
