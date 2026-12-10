# Raptor Desktop

Raptor is a personalized Ubuntu 24.04 LTS desktop setup with a Zorin-inspired look: a familiar bottom taskbar and app menu, dark theme, Papirus icons, Inter font, original Raptor artwork, and a custom startup watermark. It is not affiliated with Zorin OS.

## Install

Start with Ubuntu 24.04 Desktop, log in to your normal account, and replace the included `logo.png` with your custom PNG if desired. Open Terminal here and run:

```bash
sudo bash install.sh
```

Reboot to see the Raptor startup screen, then log in. The Plymouth BGRT theme uses the motherboard logo where the firmware places it and displays `logo.png` as the bottom watermark. This depends on your firmware exposing a BGRT image and the boot graphics mode preserving it; a fallback splash may appear on other hardware. Log out and back in if needed for desktop extensions. Open **Extensions** and enable **Dash to Panel** and **Arc Menu**. In Dash to Panel settings, place the panel at the bottom and use a height near 48 px. Arc Menu supplies the app launcher. Run `raptor-appearance light` or `raptor-appearance dark` to switch appearance.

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
