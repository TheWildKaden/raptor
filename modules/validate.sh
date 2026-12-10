# module: validate
# depends: 
if [[ $EUID -ne 0 ]]; then echo 'Run with sudo on Ubuntu 24.04 Desktop'; exit 1; fi
TARGET_USER=${SUDO_USER:-}
if [[ -z "$TARGET_USER" || "$TARGET_USER" == root ]]; then echo 'Run from your desktop account with sudo'; exit 1; fi
. /etc/os-release
if [[ $ID != ubuntu || $VERSION_ID != 24.04 ]]; then echo 'Raptor currently supports Ubuntu 24.04 only'; exit 1; fi
