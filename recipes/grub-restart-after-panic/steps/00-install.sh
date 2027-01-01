#!/bin/bash
set -euo pipefail

# Without this option, a system without a usable root file system waits forever in the shell of the
# initramfs, or after a kernel panic. Rugix sets the same option for Raspberry Pi systems by itself.
GRUB_CFG="${RUGIX_LAYER_DIR}/roots/boot/grub.cfg"

# shellcheck disable=SC2016
sed -i 's|^linux /vmlinuz ${rugpi_bootargs}$|& panic=10|' "$GRUB_CFG"

if ! grep -q '^linux .* panic=10$' "$GRUB_CFG"; then
    echo "ERROR: could not add the panic option to $GRUB_CFG" >&2
    cat "$GRUB_CFG" >&2
    exit 1
fi
