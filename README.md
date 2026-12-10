# Raptor Desktop

Raptor is a personalized Ubuntu 24.04 LTS desktop setup with a Zorin-inspired look: a KDE Plasma desktop, Raptor wallpaper, Papirus icons, Inter font, and a custom startup watermark. It is not affiliated with Zorin OS.

## Install

Start with Ubuntu 24.04 Desktop, log in to your normal account, and replace the included `logo.png` with your custom PNG if desired. Open Terminal here and run:

```bash
sudo bash install.sh
```

Reboot, choose **Plasma** at the login screen, and sign in. Raptor applies its wallpaper on first Plasma login. KDE System Settings lets you customize panels, widgets, themes, shortcuts, and window behavior. To choose another wallpaper, run `raptor-customize wallpaper /path/to/image` in a Plasma session.

Linux already schedules applications across available CPU cores. Raptor does not cap core usage; task performance still depends on the application and hardware. The ISO build is still pending, so there is no ISO build setting to tune yet.

## Scope

The installer checks its artwork and PNG before making changes and restores the previous Plymouth theme if boot splash setup fails. It does not partition disks. Test on spare hardware or a VM before using it on your main computer. This project is a visual customization; no performance claim has been benchmarked. This setup keeps Ubuntu's package sources, updates, installer, and OS identity. It does not create a bootable ISO or replace Ubuntu branding throughout the system. Make a backup before changing your everyday computer. The installer is intended for a fresh Ubuntu 24.04 GNOME desktop and requires an internet connection.

The installer is divided into `modules/*.sh`. The Mermaid diagram below is generated from their `# depends:` metadata. GitHub renders it as a preview. To update it automatically on each local commit, run `git config core.hooksPath .githooks` once in your clone. CI checks the diagram on every push and pull request, including commits made without the hook.

## Module diagram

<!-- BEGIN GENERATED MODULE DIAGRAM -->
```mermaid
flowchart LR
    install["install.sh"]
    appearance["appearance"]
    desktop --> appearance
    artwork["artwork"]
    packages --> artwork
    boot["boot"]
    artwork --> boot
    branding["branding"]
    appearance --> branding
    desktop["desktop"]
    packages --> desktop
    artwork --> desktop
    packages["packages"]
    validate --> packages
    validate["validate"]
    install --> validate
```
<!-- END GENERATED MODULE DIAGRAM -->

## ISO builds

Run the **Build Raptor ISO** workflow in GitHub Actions, or run `sudo bash scripts/build-iso.sh` on Ubuntu 24.04 with `live-build`, `xorriso`, `squashfs-tools`, and `debootstrap` installed. Local builds keep `build/cache` so repeat builds can reuse downloaded packages. GitHub Actions caches that directory between runs. The build places `raptor-noble-amd64.iso` and its SHA-256 file at the repository root when successful. The image includes the desktop packages in its compressed filesystem; it does not download them during live startup. Boot and installation still require testing before a release.
