# KLOR Keyboard Firmware (QMK, RP2040)

Split keyboard `electronlab/klor`, LAYOUT_polydactyl, RP2040.

## Rules

- **NEVER modify the `_GAMING` layer** in `keymaps/default/keymap.c`. It is intentionally different (no home-row mods, plain keys for gaming). Leave it as-is in any keymap edit.
- Base layer 0 = `_COLEMAK_DH` (Colemak-DH). Keep it as the boot/default layer.
- Thumb cluster convention (user preference): **Backspace on LEFT thumb, Space on RIGHT thumb** (`LT(_NAV,KC_BSPC)` left, `LT(_NUM,KC_SPC)` right). Applies to base layers, not `_GAMING`.
- Layers are referenced by enum name (`_COLEMAK_DH`, `_QWERTY`, `_GALLIUM`, `_NIGHT`, `_BUNYA`, `_NAV`, `_MOUSE`, `_NUM`, `_SYM`, `_FUN`, `_MEDIA`, `_GAMING`). Adding a layer to the enum renumbers all — `TO(0)` means "base layer".
- When adding a base layer, wire ALL of: layer enum, custom keycode + `set_single_persistent_default_layer` case, `keymaps[]` block, OLED `layer_state_set_kb` case, `encoder_map[]` entry, combos.

## Build

No local QMK install. Build via Docker:

```bash
bash FIRMWARE/qmk_rp2040/electronlab/build.sh
```

The script:
1. Copies `klor/` into `~/qmk_firmware/keyboards/electronlab/` (qmk_firmware must be cloned once: `git clone --recurse-submodules https://github.com/qmk/qmk_firmware.git ~/qmk_firmware`)
2. Compiles in `ghcr.io/qmk/qmk_cli` container: `qmk compile -kb electronlab/klor -km default`
3. Copies firmware to `/mnt/d/electron_bunya.uf2`

Flash: bootloader mode (RPI-RP2 drive) → copy the `.uf2` onto it.

Known harmless warning: `SPLIT_TRANSPORT_MIRROR` redefined.

## Key files

- `FIRMWARE/qmk_rp2040/electronlab/klor/keymaps/default/keymap.c` — main keymap
- `FIRMWARE/qmk_rp2040/electronlab/klor/config.h` — keyboard config
- `FIRMWARE/qmk_rp2040/electronlab/build.sh` — Docker build script
- `.github/workflows/build.yml` — CI build (uploads `.uf2` artifact)
