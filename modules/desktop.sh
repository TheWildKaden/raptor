# module: desktop
# depends: packages, artwork
install -Dm755 "$RAPTOR_DIR/scripts/raptor-customize" /usr/local/bin/raptor-customize
install -Dm644 "$RAPTOR_DIR/config/raptor-first-login.desktop" /etc/xdg/autostart/raptor-first-login.desktop
