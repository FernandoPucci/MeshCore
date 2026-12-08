#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
PORT="${1:-${UPLOAD_PORT:-/dev/ttyUSB0}}"

if command -v pio >/dev/null 2>&1; then
  PIO_BIN="$(command -v pio)"
elif [[ -x "${HOME}/.platformio/penv/bin/pio" ]]; then
  PIO_BIN="${HOME}/.platformio/penv/bin/pio"
else
  echo "PlatformIO não encontrado. Instale-o ou defina PIO_BIN." >&2
  exit 1
fi

echo "Gravando Heltec V3 pela porta ${PORT}"
"${PIO_BIN}" -d "${ROOT_DIR}" run \
  -e Heltec_v3_companion_radio_ble \
  -t upload \
  --upload-port "${PORT}"
