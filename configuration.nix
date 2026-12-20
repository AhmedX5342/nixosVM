{ config, lib, pkgs, ... }:

{
  imports =
    [
      ./hardware-configuration.nix
    ];

  # Use the systemd-boot EFI boot loader.
  #boot.loader.systemd-boot.enable = true;
  #boot.loader.efi.canTouchEfiVariables = true;

  # VM guest integration
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/vda";
  services.qemuGuest.enable = true;
  services.spice-vdagentd.enable = true;

  networking.hostName = "nixos-vm"; # Define your hostname.

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;
  #networking.wireless.enable = true;

  # Virtual machines
  virtualisation.libvirtd.enable = true;
  programs.virt-manager.enable = true;
 
  # Set your time zone.
  time.timeZone = "Africa/Cairo";

  # Enable the X11 windowing system.
  # services.xserver.enable = true;
  services.xserver = {
	enable = true;
	autoRepeatDelay = 660;
	autoRepeatInterval = 40;
	xkb = {
	  layout = "us,ara";
	  options = "grp:win_space_toggle";
	};
	windowManager.i3 = {
		enable = true;
		extraPackages = with pkgs; [i3status i3lock dmenu];
	};
	displayManager.defaultSession = "none+i3";
  };
  services.displayManager.ly.enable = true;
  

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.ahmed = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "libvirtd" ]; # Enable ‘sudo’ for the user.
    packages = with pkgs; [
      tree
    ];
  };
  
  # Start the SSH agent automatically
  programs.ssh.startAgent = true;

  # Automatically point GitHub to your specific key
  programs.ssh.extraConfig = ''
    Host github.com
      HostName github.com
      User git
      IdentityFile ~/.ssh/id_ed25519
      IdentitiesOnly yes
  '';

  # Enable firefox
  programs.firefox.enable = true;
  
  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.blueman.enable = true;
  
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  services.vnstat.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    thunar
    kitty
    btop
    curl
    ripgrep
    spice-vdagent
    
    #Thumbnail support
    gdk-pixbuf
    ffmpegthumbnailer
    ffmpeg-headless
    evince
  ];

  fonts.packages = with pkgs; [
	nerd-fonts.jetbrains-mono
	nerd-fonts.ubuntu
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  xdg.portal = {
	  enable = true;
	  xdgOpenUsePortal = true;

	  extraPortals = [
	    pkgs.xdg-desktop-portal-gtk
	  ];

	  config.common.default = "*";
  };

  services.dbus.enable = true;

  services.gnome.gnome-keyring.enable = true;
  services.gnome.gcr-ssh-agent.enable = false;
  security.pam.services.ly.enableGnomeKeyring = true;
  
  services.pipewire = {
	  enable = true;
	  alsa.enable = true;
	  pulse.enable = true;
	  jack.enable = true;
 };
  security.rtkit.enable = true;

  system.stateVersion = "26.05";
  
  programs.dconf.enable = true;
  
  # Thunar thumbnail service and settings
  services.tumbler.enable = true;
  programs.xfconf.enable = true;

  # Make thumbnailer definitions available system-wide
  environment.pathsToLink = [
    "/share/thumbnailers"
  ];
  
  #Disabling mouse while typing
  services.libinput = {
	  enable = true;
	  touchpad.disableWhileTyping = true;
	};
}

