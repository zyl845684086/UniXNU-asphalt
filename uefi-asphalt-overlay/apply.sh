#!/bin/sh
# Apply the UniXNU-asphalt UEFI overlay onto a uefi-liuqin (Mu-Silicium) checkout.
#   usage: uefi-asphalt-overlay/apply.sh <uefi-checkout-dir>
# Copies Platforms/Lenovo/asphaltPkg and Resources/Configs/asphalt.toml into the checkout.
set -eu
UEFI=${1:?usage: apply.sh <uefi-checkout-dir>}
HERE=$(cd "$(dirname "$0")" && pwd)
[ -d "$UEFI/Platforms" ] || { echo "not a uefi-liuqin checkout: $UEFI" >&2; exit 1; }
cp -R "$HERE/Platforms/Lenovo" "$UEFI/Platforms/"
cp "$HERE/Resources/Configs/asphalt.toml" "$UEFI/Resources/Configs/asphalt.toml"
echo "asphalt overlay applied to $UEFI"
