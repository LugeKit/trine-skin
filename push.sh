#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="/sdcard/Android/data/com.osfans.trime/files/rime"
SKIN_FILE="${1:-kk.trime.yaml}"

adb push "${SCRIPT_DIR}/${SKIN_FILE}" "${TARGET_DIR}/${SKIN_FILE}"

if [[ -d "${SCRIPT_DIR}/backgrounds" ]]; then
  adb push "${SCRIPT_DIR}/backgrounds" "${TARGET_DIR}/"
fi

if [[ -d "${SCRIPT_DIR}/fonts" ]]; then
  adb push "${SCRIPT_DIR}/fonts" "${TARGET_DIR}/"
fi
