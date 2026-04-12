#!/bin/bash

# Copy klor folder to qmk_firmware directory (overwrite if exists)
# Assuming qmk_firmware is at ~/qmk_firmware
TARGET_DIR=~/qmk_firmware/keyboards/electronlab/klor

if [ -d "$TARGET_DIR" ]; then
    rm -rf "$TARGET_DIR"
fi
cd /home/fenix/workspace/KLOR/FIRMWARE/qmk_rp2040/electronlab
cp -r klor ~/qmk_firmware/keyboards/electronlab/

# Compile
qmk compile -kb electronlab/klor -km default

# Move firmware to D drive
# The .uf2 file will be in the qmk_firmware root
mv ~/qmk_firmware/.build/electronlab_klor_default.uf2 /mnt/d/electron_bunya.uf2
echo "Moved firmware to D drive"        