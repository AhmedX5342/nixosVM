{ config, pkgs, unstablePkgs, ... }:

{
  home.username = "ahmed";
  home.homeDirectory = "/home/ahmed";
  home.stateVersion = "26.05";
  home.sessionPath = [
    "$HOME/.local/bin"
  ];

  programs.bash = {
    enable = true;

    shellAliases = {
      btw = "echo I use nixos, btw";

      ll = "ls -alF";
      la = "ls -A";
      l = "ls -CF";
      fd = "fdfind";

      ahmed-testmanager = "node '/home/ahmed/programming/projects/MCQ Assessments manager/server.js'";
      ahmed-habittracker = "cd '/home/ahmed/programming/projects/habit tracker' && npm run dev";
      ahmed-fixcap = "xmodmap | grep -i 'mod3\\|mod4\\|hyper'";
      flatten = "flatten.sh";
      folder-map = "folder-map.sh";
    };

    bashrcExtra = ''
      # Custom scripts
      export PATH="$HOME/.local/bin:$PATH"

      # Prompt: [user@hostname:directory]$
      PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '

      # History
      HISTCONTROL=ignoreboth
      HISTSIZE=10000
      HISTFILESIZE=20000
      shopt -s histappend checkwinsize

      # NVM
      export NVM_DIR="$HOME/.nvm"
      [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
      [ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"

      # Flutter
      export PATH="$PATH:$HOME/flutter-sdk/flutter_linux_3.24.3-stable/flutter/bin"

      # Rust
      [ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

      # Android Studio
      export CAPACITOR_ANDROID_STUDIO_PATH=/snap/bin/android-studio

      # Zoxide
      eval "$(zoxide init bash --cmd cd)"

      # Atuin
      eval "$(atuin init bash)"

      # Supercode
      export PATH="$HOME/.supercode/bin:$PATH"

      # OpenCode
      export PATH="$HOME/.opencode/bin:$PATH"

      # pnpm
      export PNPM_HOME="$HOME/.local/share/pnpm"
      export PATH="$PNPM_HOME:$PATH"

      # Open current directory or specified path in Thunar
      open() {
        thunar "''${@:-.}" >/dev/null 2>&1 &
      }
    '';
  };

  home.packages = with pkgs; [

    # File manager and utilities
    baobab
    thunar
    copyq
    yazi
    gedit
    nautilus
    file-roller
    mpv
    imv
    gnome-text-editor
    loupe

    # Desktop environment
    (polybar.override {
      pulseSupport = true;
      i3Support = true;
    })
    rofi
    picom
    feh
    brightnessctl
    playerctl
    networkmanagerapplet
    dex
    betterlockscreen

    # Terminal
    kitty

    # Shell utilities
    fastfetch

    # Themes
    papirus-icon-theme
    adwaita-icon-theme
    gnome-themes-extra
    gsettings-desktop-schemas
    catppuccin-gtk

    # Development
    vscode
    nodejs
    unstablePkgs.neovim
    unstablePkgs.tree-sitter
    pkgs.gcc
    pkgs.gnumake
    pkgs.curl
    pkgs.git

    # Other utilities
    xset
    xmodmap
    xrandr
    yad
    procps
    jq
    bc
    pulseaudio
    xclip
    alsa-utils
    pavucontrol
  ];

  programs.git = {
    enable = true;

    userName = "Ahmed Ayman";
    userEmail = "ahmed.aaaeg@gmail.com";
  };

  gtk = {
    enable = true;
    colorScheme = "dark";

    theme = {
      name = "Yaru-blue-dark";
      package = pkgs.yaru-theme;
    };

    iconTheme = {
      name = "Yaru-blue";
      package = pkgs.yaru-theme;
    };

    cursorTheme = {
      name = "Yaru";
      package = pkgs.yaru-theme;
    };

    gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
    gtk4.extraConfig.gtk-application-prefer-dark-theme = true;
  };

  dconf.enable = true;
  dconf.settings."org/gnome/desktop/interface" = {
    gtk-theme = "Yaru-blue-dark";
    icon-theme = "Yaru-blue";
    cursor-theme = "Yaru";
    color-scheme = "prefer-dark";
  };

  xdg.configFile = {
    "i3/config".source = ./dotfiles/i3/config;

    "polybar/config.ini".source = ./dotfiles/polybar/config.ini;

    # Scripts need the executable bit, otherwise polybar and rofi get "Permission denied"
    "polybar/launch.sh" = {
      source = ./dotfiles/polybar/launch.sh;
      executable = true;
    };

    "polybar/scripts" = {
      source = ./dotfiles/polybar/scripts;
      recursive = true;
      executable = true;
    };

    "picom/picom.conf".source = ./dotfiles/picom/picom.conf;

    # Application configurations
    "kitty/kitty.conf".source = ./dotfiles/kitty/kitty.conf;
    "alacritty/alacritty.toml".source = ./dotfiles/alacritty/alacritty.toml;

    # Neovim configuration directory
    "nvim" = {
      source = ./dotfiles/nvim;
      recursive = true;
    };

    # Atuin configuration
    "atuin/config.toml".source = ./dotfiles/atuin/config.toml;

    # Rofi (launchers and scripts must be executable; .rasi themes being +x is harmless)
    "rofi" = {
      source = ./dotfiles/rofi;
      recursive = true;
      executable = true;
    };
  };

  # move scripts to ~/.local/bin
  home.file.".local/bin" = {
    source = ./dotfiles/scripts;
    recursive = true;
    executable = true;
  };

  services.xsettingsd = {
    enable = true;
    settings = {
      "Net/ThemeName" = "Yaru-blue-dark";
      "Net/IconThemeName" = "Yaru-blue";
      "Gtk/CursorThemeName" = "Yaru";
      "Gtk/FontName" = "Ubuntu 10";
    };
  };

  home.file."Pictures/screenshots/.keep".text = "";

  # bash tools
  programs.atuin = {
    enable = true;
    enableBashIntegration = true;
  };

  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
  };

  # default filemanager: nautilus
  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "inode/directory" = [ "org.gnome.Nautilus.desktop" ];
      "application/x-gnome-saved-search" = [ "org.gnome.Nautilus.desktop" ];

      # Images
      "image/png" = "org.gnome.Loupe.desktop";
      "image/jpeg" = "org.gnome.Loupe.desktop";
      "image/webp" = "org.gnome.Loupe.desktop";
      "image/gif" = "org.gnome.Loupe.desktop";

    };
  };

  # dunst for i3 notifications
  services.dunst = {
    enable = true;
    settings = {
      global = {
        width = 350;
        height = 150;
        offset = "20x50";
        origin = "top-right";
        corner_radius = 10;
        frame_width = 2;
        font = "JetBrainsMono Nerd Font 10";
        format = "<b>%s</b>\\n%b";
        markup = "full";
        alignment = "left";
        vertical_alignment = "center";
        stack_duplicates = true;
        show_age_threshold = 60;
        mouse_left_click = "close_current";
        mouse_right_click = "close_all";
      };
    };
  };
}
