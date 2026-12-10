# module: desktop
# depends: packages, artwork
runuser -u "$TARGET_USER" -- dbus-run-session bash -c '
  gsettings set org.gnome.desktop.background picture-uri "file:///usr/share/backgrounds/raptor/raptor-wallpaper.svg"
  gsettings set org.gnome.desktop.background picture-uri-dark "file:///usr/share/backgrounds/raptor/raptor-wallpaper.svg"
  gsettings set org.gnome.desktop.interface icon-theme "Papirus-Dark"
  gsettings set org.gnome.desktop.interface font-name "Inter 11"
  gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"
  gsettings set org.gnome.desktop.wm.preferences button-layout ":minimize,maximize,close"
'
