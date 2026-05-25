{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  boot.extraModulePackages = with config.boot.kernelPackages; [];

  boot.kernelModules = [ "bidirectional" "ashmem_linux" ];
  boot.loader = {
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot";
    };
    grub = {
      enable = true;
      devices = [ "nodev" ];
      efiSupport = true;
      useOSProber = true;
    };
  };

  boot.plymouth = {
    enable = true;
    logo = "${pkgs.nixos-icons}/share/icons/hicolor/128x128/apps/nix-snowflake.png";
  };

  networking = {
    hostName = "GieraltowskiPC";
    networkmanager.enable = true;
  };

  time.timeZone = "Europe/Warsaw";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_ADDRESS = "pl_PL.UTF-8";
      LC_IDENTIFICATION = "pl_PL.UTF-8";
      LC_MEASUREMENT = "pl_PL.UTF-8";
      LC_MONETARY = "pl_PL.UTF-8";
      LC_NAME = "pl_PL.UTF-8";
      LC_NUMERIC = "pl_PL.UTF-8";
      LC_PAPER = "pl_PL.UTF-8";
      LC_TELEPHONE = "pl_PL.UTF-8";
      LC_TIME = "pl_PL.UTF-8";
    };
  };

  console.keyMap = "pl2";

  virtualisation.waydroid.enable = true;

  services = {
    dbus.enable = true;
    xserver = {
      enable = true;
      displayManager.defaultSession = "Gnome";
      desktopManager.gnome.enable = true;
      xkb.layout = "pl";
      videoDrivers = [ "nvidia" ];
    };

    gnome.gnome-keyring.enable = true;
    gnome.gnome-browser-connector.enable = true;
    displayManager.ly.enable = true;

    printing.enable = true;
    blueman.enable = true;

    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      pulse.enable = true;
    };

    flatpak.enable = true;
  };

  hardware = {
    bluetooth.enable = true;
    nvidia = {
      modesetting.enable = true;
      powerManagement.enable = true;
      open = false;
      nvidiaSettings = true;
      package = config.boot.kernelPackages.nvidiaPackages.stable;
    };
    opengl = {
      enable = true;
    };
  };

  virtualisation.docker = {
    enable = true;
  };

  security = {
    rtkit.enable = true;
    polkit.enable = true;
  };
  programs = {
    zsh.enable = true;
    firefox.enable = true;
    hyprland = {
      enable = true;
    };
    nix-ld.enable = true;
    java = {
      enable = true;
      package = pkgs.temurin-bin-21;
    };
  };

  environment.variables = {
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    WLR_NO_HARDWARE_CURSORS = "1";
  };

  users = {
    defaultUserShell = pkgs.zsh;
    users.gieraltowski = {
      isNormalUser = true;
      description = "Gierałtowski";
      extraGroups = [ "networkmanager" "wheel" "uucp" "dialout" "lxd" "cdrom" "audio" ];
    };
  };

  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    pavucontrol
    kdePackages.k3b
    quickshell
    gnomeExtensions.dash2dock-lite
    gnomeExtensions.dash-to-dock
    git
    python3
    python313Packages.pip
    dbus
    dbus-cpp
    pkg-config
    dbus-glib
    python313Packages.dbus-python
    discord
    hyprland
    ly
    kitty
    neovim
    wofi
    firefox
    neofetch
    vscode
    unrar
    unzip
    kew
    cmatrix
    hyprlock
    hyprpaper
    cmake
    ninja
    esptool
    gnutar
    nwg-look
    pulseaudio
    blueman
    bluez
    killall
    zsh
    oh-my-zsh
    reaper
    nvidia-vaapi-driver
    wlogout
    waydroid
    bottles
    github-desktop
    openboard
    jdk21
    temurin-bin-21
    xfce.thunar
    espflash
    screen
    gcc
    vlc
    wine
    gnumake
    metasploit
    nmap
    go
    gox
    gow
    docker
    docker-compose
    kicad-small
    stdenv.cc.cc.lib
    freerouting
    zig
    libsForQt5.pulseaudio-qt
    libx11
    xorg.libX11
    xorg.libXrandr
    xorg.libXinerama
    xorg.libXcursor
    xorg.libXi
    libnvidia-container
    drawing
    ghidra
    wireshark
    wine
    qbittorrent
    mprisence
    opencode
    monero-gui
    electrum
    fancontrol-gui
    steam
  ];

  system.stateVersion = "25.11";
}