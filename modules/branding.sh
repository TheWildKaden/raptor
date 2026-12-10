# module: branding
# depends: appearance
install -Dm644 /dev/stdin /etc/issue.d/raptor.issue <<'ISSUE'
Raptor Desktop on Ubuntu 24.04 LTS
ISSUE
echo 'Raptor installed. Select Plasma at login; its first login applies the Raptor wallpaper.'
