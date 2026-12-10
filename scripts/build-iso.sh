#!/usr/bin/env bash
set -euo pipefail
if [[ $EUID -ne 0 ]]; then
  echo 'Run with sudo on Ubuntu 24.04 or Ubuntu 24.04 under WSL2' >&2
  exit 1
fi
for tool in lb debootstrap xorriso mksquashfs isohybrid; do
  command -v "$tool" >/dev/null || { echo "Missing $tool; install build dependencies from README.md" >&2; exit 1; }
done
repo_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
build_dir=${RAPTOR_BUILD_DIR:-$repo_root/build}
mkdir -p "$build_dir"
cd "$build_dir"
lb config --distribution noble --architectures amd64 --binary-images iso-hybrid --bootloader grub-efi --archive-areas 'main restricted universe multiverse' --mirror-bootstrap http://archive.ubuntu.com/ubuntu/ --mirror-chroot http://archive.ubuntu.com/ubuntu/ --mirror-binary http://archive.ubuntu.com/ubuntu/ --linux-flavours generic --bootappend-live 'boot=live components quiet splash'
mkdir -p config/package-lists config/includes.chroot/usr/share/backgrounds/raptor config/includes.chroot/usr/share/plymouth/themes/raptor config/includes.chroot/usr/local/bin config/includes.chroot/etc/xdg/autostart
cat > config/package-lists/raptor.list.chroot <<'PACKAGES'
linux-image-generic
live-boot
live-config
kubuntu-desktop
calamares
papirus-icon-theme
fonts-inter
plymouth
PACKAGES
cp "$repo_root/raptor-wallpaper.svg" config/includes.chroot/usr/share/backgrounds/raptor/
cp "$repo_root/raptor.plymouth" "$repo_root/logo.png" config/includes.chroot/usr/share/plymouth/themes/raptor/
cp "$repo_root/scripts/raptor-customize" config/includes.chroot/usr/local/bin/
cp "$repo_root/config/raptor-first-login.desktop" config/includes.chroot/etc/xdg/autostart/
lb build
iso=$(find . -maxdepth 1 -name '*.iso' -print -quit)
[[ -n "$iso" ]] || { echo 'live-build produced no ISO' >&2; exit 1; }
cp "$iso" "$repo_root/raptor-noble-amd64.iso"
sha256sum "$repo_root/raptor-noble-amd64.iso" > "$repo_root/raptor-noble-amd64.iso.sha256"
