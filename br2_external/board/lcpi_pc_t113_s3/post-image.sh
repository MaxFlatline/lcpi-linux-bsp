#!/bin/sh

set -e

BOARD_DIR="$(dirname "$0")"

mkdir -p "${BINARIES_DIR}/extlinux"

cp "${BOARD_DIR}/extlinux.conf" \
   "${BINARIES_DIR}/extlinux/extlinux.conf"

mkdir -p "${BINARIES_DIR}/overlays"

for file in "${BOARD_DIR}/overlays"/*.dtso; do
    if [ -f "$file" ]; then
        name="$(basename "$file" .dtso)"
        "${HOST_DIR}/bin/dtc" -@ -I dts -O dtb \
             -o "${BINARIES_DIR}/overlays/${name}.dtbo" "$file"
    fi
done

