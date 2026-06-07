#!/bin/bash
set -e

# Build klor firmware via QMK Docker image (no local qmk/toolchain needed).

KLOR_SRC=/home/fenix/playground/keyboard/KLOR/FIRMWARE/qmk_rp2040/electronlab/klor
QMK_DIR="$HOME/qmk_firmware"
KB=electronlab/klor
KM=default
UF2_OUT=/mnt/d/electron_bunya.uf2

# qmk_firmware must exist (clone once: git clone --recurse-submodules https://github.com/qmk/qmk_firmware.git ~/qmk_firmware)
if [ ! -f "$QMK_DIR/Makefile" ]; then
    echo "ERROR: $QMK_DIR not found. Clone it first:"
    echo "  git clone --recurse-submodules https://github.com/qmk/qmk_firmware.git ~/qmk_firmware"
    exit 1
fi

# Copy klor into qmk tree (overwrite)
rm -rf "$QMK_DIR/keyboards/electronlab/klor"
mkdir -p "$QMK_DIR/keyboards/electronlab"
cp -r "$KLOR_SRC" "$QMK_DIR/keyboards/electronlab/"

# Compile inside Docker
docker run --rm -v "$QMK_DIR":/qmk_firmware -w /qmk_firmware \
    ghcr.io/qmk/qmk_cli qmk compile -kb "$KB" -km "$KM"

# Move firmware to D drive
cp "$QMK_DIR/${KB/\//_}_${KM}.uf2" "$UF2_OUT"
echo "Moved firmware to $UF2_OUT"
