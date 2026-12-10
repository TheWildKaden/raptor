# module: boot
# depends: artwork
install -Dm644 "$RAPTOR_DIR/raptor.plymouth" /usr/share/plymouth/themes/raptor/raptor.plymouth
LOGO_SOURCE="$RAPTOR_DIR/logo.png"
if [[ ! -f "$LOGO_SOURCE" ]]; then echo 'Place your logo.png beside install.sh before installing'; exit 1; fi
install -Dm644 "$LOGO_SOURCE" /usr/share/plymouth/themes/raptor/logo.png
plymouth-set-default-theme -R raptor
