#!/usr/bin/env bash
set -euo pipefail
if [[ $EUID -ne 0 ]]; then echo 'Run with sudo on Ubuntu 24.04 Desktop'; exit 1; fi
TARGET_USER=${SUDO_USER:-}
if [[ -z "$TARGET_USER" || "$TARGET_USER" == root ]]; then echo 'Run from your desktop account with sudo'; exit 1; fi
. /etc/os-release
if [[ $ID != ubuntu || $VERSION_ID != 24.04 ]]; then echo 'Raptor currently supports Ubuntu 24.04 only'; exit 1; fi
apt-get update
apt-get install -y gnome-shell-extension-dash-to-panel gnome-shell-extension-arc-menu gnome-tweaks papirus-icon-theme fonts-inter plymouth
install -Dm644 "$(dirname "$0")/raptor-wallpaper.svg" /usr/share/backgrounds/raptor/raptor-wallpaper.svg
install -Dm644 "$(dirname "$0")/raptor-logo.svg" /usr/share/icons/hicolor/scalable/apps/raptor-logo.svg
install -Dm644 "$(dirname "$0")/raptor.plymouth" /usr/share/plymouth/themes/raptor/raptor.plymouth
LOGO_SOURCE="$(dirname "$0")/logo.png"
if [[ ! -f "$LOGO_SOURCE" ]]; then echo 'Place your logo.png beside install.sh before installing'; exit 1; fi
install -Dm644 "$LOGO_SOURCE" /usr/share/plymouth/themes/raptor/logo.png
plymouth-set-default-theme -R raptor
runuser -u "$TARGET_USER" -- dbus-run-session bash -c '
  gsettings set org.gnome.desktop.background picture-uri "file:///usr/share/backgrounds/raptor/raptor-wallpaper.svg"
  gsettings set org.gnome.desktop.background picture-uri-dark "file:///usr/share/backgrounds/raptor/raptor-wallpaper.svg"
  gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark"
  gsettings set org.gnome.desktop.interface font-name "Inter 11"
  gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"
  gsettings set org.gnome.desktop.wm.preferences button-layout ":minimize,maximize,close"
'
cat > /usr/local/bin/raptor-appearance <<'SCRIPT'
#!/usr/bin/env bash
set -euo pipefail
case "${1:-}" in
  dark) gsettings set org.gnome.desktop.interface color-scheme prefer-dark ;;
  light) gsettings set org.gnome.desktop.interface color-scheme prefer-light ;;
  *) echo 'Usage: raptor-appearance dark|light'; exit 2 ;;
esac
SCRIPT
chmod +x /usr/local/bin/raptor-appearance
cat > /etc/issue.d/raptor.issue <<'ISSUE'
Raptor Desktop on Ubuntu 24.04 LTS
ISSUE
echo 'Raptor installed. Log out and back in, then enable Dash to Panel and Arc Menu in Extensions.'
