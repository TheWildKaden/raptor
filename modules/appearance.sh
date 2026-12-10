# module: appearance
# depends: desktop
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
