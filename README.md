# Raptor Desktop

Raptor is a personalized Ubuntu 24.04 LTS desktop setup with a Zorin-inspired look: a KDE Plasma desktop, Raptor wallpaper, Papirus icons, Inter font, and a custom startup watermark. It is not affiliated with Zorin OS.

## Install

Start with Ubuntu 24.04 Desktop, log in to your normal account, and replace the included `logo.png` with your custom PNG if desired. Open Terminal here and run:

```bash
sudo bash install.sh
```

Reboot, choose **Plasma** at the login screen, and sign in. Raptor applies its wallpaper on first Plasma login. KDE System Settings lets you customize panels, widgets, themes, shortcuts, and window behavior. To choose another wallpaper, run `raptor-customize wallpaper /path/to/image` in a Plasma session.

Linux already schedules applications across available CPU cores. Raptor does not cap core usage; task performance still depends on the application and hardware. ISO compression uses the build machine’s available CPU resources, while package download time depends mainly on the connection and cache.

## Scope

The installer checks its artwork and PNG before making changes and restores the previous Plymouth theme if boot splash setup fails. It does not partition disks. Test on spare hardware or a VM before using it on your main computer. This project is a visual customization; no performance claim has been benchmarked. This setup keeps Ubuntu's package sources, updates, installer, and OS identity. The separate ISO build script is experimental; boot and installation are not yet verified. It does not replace Ubuntu branding throughout the system. Make a backup before changing your everyday computer. The installer is intended for a fresh Ubuntu 24.04 GNOME desktop and requires an internet connection.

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

## Build an ISO on Ubuntu 24.04

Use a machine with at least 20 GB free and a reliable internet connection. From a terminal in the cloned repository:

```bash
sudo apt-get update
sudo apt-get install -y live-build xorriso squashfs-tools debootstrap syslinux-utils git
sudo bash scripts/build-iso.sh
sha256sum -c raptor-noble-amd64.iso.sha256
```

The output is `raptor-noble-amd64.iso` in this directory. Repeat builds reuse downloads in `build/cache`. To change the watermark, replace `logo.png` before building. The desktop packages are embedded in the ISO filesystem.

## Build on Windows

Use **WSL2 with Ubuntu 24.04**. In an administrator PowerShell window, install it once:

```powershell
wsl --install -d Ubuntu-24.04
```

Reboot if Windows requests it, open Ubuntu, create your Linux user, then run these commands **inside Ubuntu**. Keep the repository in your Linux home directory, not `/mnt/c`:

```bash
sudo apt-get update
sudo apt-get install -y git live-build xorriso squashfs-tools debootstrap syslinux-utils
git clone https://github.com/TheWildKaden/raptor.git
cd raptor
sudo bash scripts/build-iso.sh
sha256sum -c raptor-noble-amd64.iso.sha256
```

The resulting file is available from Windows at `\\wsl.localhost\Ubuntu-24.04\home\<your-user>\raptor\raptor-noble-amd64.iso`. WSL2 must support loop mounts for live-build; if it does not, build on native Ubuntu or use the GitHub Actions workflow.

GitHub Actions runs the same script through **Build Raptor ISO** and uploads successful images as workflow artifacts. An artifact is not a release. Boot and installation need to pass a real VM test before publishing a release.
