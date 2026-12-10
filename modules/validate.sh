# module: validate
# depends: 
if [[ $EUID -ne 0 ]]; then echo 'Run with sudo on Ubuntu 24.04 Desktop'; exit 1; fi
TARGET_USER=${SUDO_USER:-}
if [[ -z "$TARGET_USER" || "$TARGET_USER" == root ]]; then echo 'Run from your desktop account with sudo'; exit 1; fi
. /etc/os-release
if [[ $ID != ubuntu || $VERSION_ID != 24.04 ]]; then echo 'Raptor currently supports Ubuntu 24.04 only'; exit 1; fi
if [[ ! -f "$RAPTOR_DIR/logo.png" ]] || [[ "$(head -c 8 "$RAPTOR_DIR/logo.png" | od -An -tx1 | tr -d ' \n')" != 89504e470d0a1a0a ]]; then
  echo 'A valid logo.png is required before changing boot settings' >&2
  exit 1
fi
if [[ ! -f "$RAPTOR_DIR/raptor-wallpaper.svg" ]]; then
  echo 'Raptor wallpaper is missing' >&2
  exit 1
fi
