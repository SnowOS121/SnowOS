#!/usr/bin/env bash
# Builds the installable Snow OS live ISO. Run on a Fedora machine or VM with root and internet access.
# Usage: ./build-snow-os.sh [fedora-release]   (default: 43)
set -euo pipefail
cd "$(dirname "$0")"
RELEASE="${1:-43}"
[ -f snow-os.html ] || { echo "snow-os.html is missing from this folder"; exit 1; }
sudo dnf install -y lorax-lmc-novirt pykickstart dnf-plugins-core
sed "s|@SNOW_HTML@|$PWD/snow-os.html|" snow-os-installable.ks.in > build.ks
ksvalidator build.ks
echo "Checking packages against Fedora $RELEASE..."
missing=""
dnf -q --releasever="$RELEASE" group info workstation-product-environment >/dev/null 2>&1 || missing="$missing @workstation-product-environment"
for p in chromium cage NetworkManager-wifi bluez brightnessctl wireplumber pipewire-alsa linux-firmware sof-firmware intel-media-driver mesa-dri-drivers anaconda-live; do
  dnf -q --releasever="$RELEASE" repoquery --available "$p" 2>/dev/null | grep -q . || missing="$missing $p"
done
[ -z "$missing" ] || { echo "Not found in Fedora $RELEASE:$missing"; echo "Edit snow-os-installable.ks.in and rerun."; exit 1; }
echo "Package check passed."
sudo livemedia-creator --make-iso --nomacboot --no-virt \
  --ks "$PWD/build.ks" --project "Snow OS" --releasever "$RELEASE" \
  --volid SNOWOS --resultdir "$PWD/out" --tmp /var/tmp/snow-os-build
find "$PWD/out" -name '*.iso' -print
