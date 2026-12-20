# NixOS VM Configuration
 
My minimal NixOS virtual machine configuration built with **Nix Flakes** and **Home Manager**.
 
This VM is a reduced version of my main NixOS setup ([AhmedX5342/nixos](https://github.com/AhmedX5342/nixos)). It is only used for writing, building and testing code, so it contains as little as possible.
 
## Features
 
- Nix Flakes and Home Manager
- NixOS 26.05
- X11 and i3 Window Manager
- Ly Display Manager
- Kitty terminal
- VS Code
- Firefox
- Thunar file manager
- Node.js and npm
- Atuin shell history
- Zoxide directory navigation
- Git configuration
- SPICE and QEMU guest agents (display resize and clipboard)
 
## Repository Structure
 
```
.
├── flake.nix
├── flake.lock
├── configuration.nix
├── home.nix
├── hardware-configuration.nix
└── dotfiles
    ├── i3
    ├── kitty
    └── scripts
```
 
## Configuration
 
- **configuration.nix** – System settings, bootloader, networking, display server, window manager and VM guest services.
- **home.nix** – User packages, shell configuration, Git and Home Manager settings.
- **flake.nix** – Nixpkgs and Home Manager inputs, system configuration and deployment.
- **hardware-configuration.nix** – Hardware configuration generated for this VM.
- **dotfiles/** – Application and script configurations.
 
## Virtual Machine Setup
 
The VM runs in virt-manager. Recommended settings:
 
- 8 GB RAM, 4 CPUs, 40 GB disk
- Display: Spice
- Video: Virtio (3D acceleration off)
- Network: default NAT
- Channel: `com.redhat.spice.0` (Spice agent)
 
Install NixOS with the graphical installer, choose **No desktop** and tick **Allow unfree software**. The installed system only contains what this flake defines.
 
## Installation
 
Install NixOS in the VM, log in on the console, then clone the repository:
 
```
nix-shell -p git
git clone https://github.com/AhmedX5342/nixosVM.git ~/nixosVM
cd ~/nixosVM
```
 
Generate the hardware configuration for this VM (never reuse the one from the main machine):
 
```
cp /etc/nixos/hardware-configuration.nix .
git add -A
```
 
Rebuild the system:
 
```
sudo nixos-rebuild switch --flake ~/nixosVM#nixos-vm --extra-experimental-features 'nix-command flakes'
```
 
The extra flag is only needed the first time. After that, rebuild with:
 
```
git add -A
sudo nixos-rebuild switch --flake ~/nixosVM#nixos-vm
```
 
## Bootloader
 
This VM is installed in BIOS mode, so it uses GRUB:
 
```nix
boot.loader.grub.enable = true;
boot.loader.grub.device = "/dev/vda";
```
 
systemd-boot only works on UEFI VMs.
 
## Dotfiles
 
User configurations are managed through Home Manager.
 
Configurations include:
 
- i3 window manager
- Kitty
- Shell utilities
- Scripts
 
## Scripts
 
scripts in /dotfiles/scripts are copied into ~/.local/bin
 
note: every script must be executable in git (mode 100755), otherwise it fails with "Permission denied" after a rebuild. check with:
 
```
grep -rIl '^#!' dotfiles | while read -r f; do [ -x "$f" ] || echo "$f"; done
grep -rIl '^#!' dotfiles | xargs chmod +x
git add -A
```
 
## Display
 
The VM may start at 1024x768. Set the resolution with:
 
```
xrandr --output Virtual-1 --mode 1920x1080
```
 
Or use virt-manager's "Resize guest to match window size" (needs `spice-vdagent` running).
 
note: if the screen looks frozen and only updates when i3 reloads, kill the compositor (`pkill picom`). compositing is unreliable in VMs without GPU acceleration.
 
## Keyboard and Clipboard
 
- the VM's i3 uses Alt (Mod1) as the modifier so it does not clash with the host's i3 (Super)
- press Ctrl + Alt to release the mouse and keyboard from the VM window
- in kitty: Ctrl + Shift + C to copy, Ctrl + Shift + V to paste
- clipboard sharing with the host needs `spice-vdagentd` in configuration.nix and `exec --no-startup-id spice-vdagent` in the i3 config
 
note: sharing the clipboard lets anything inside the VM read what is copied on the host. to disable it, set `<clipboard copypaste='no'/>` in the VM's libvirt XML and paste through SSH instead.
 
## Notes
 
- run `git add -A` before every rebuild, flakes only see tracked files
- no shared folders, move code in and out with git
- no personal accounts or browser sync inside the VM
- the VM is disposable, everything important lives in git
 
