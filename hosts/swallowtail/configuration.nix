
{
  config, pkgs, sources, ...
}:
let
  sources = import ../../npins;
  glide-bin-unwrapped = pkgs.callPackage "${sources.glide}/package.nix" {};
  glide = pkgs.wrapFirefox glide-bin-unwrapped {};
  hjem = import sources.hjem { };
in
  {

  imports =
    [
      ./hardware-configuration.nix
      hjem.nixosModules.default
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  boot.kernelParams = [
    "amdgpu.dcdebugmask=0x450"
  ];

  networking.hostName = "swallowtail";

  networking.networkmanager.enable = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = false;
      };
      Policy = {
        AutoEnable = true;
      };
    };
  };

  time.timeZone = "America/New_York";

  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # Flatpak
  services.flatpak.enable = true;
  
  # Niri
  programs.niri.enable = true;
  programs.dux-shell.enable = true;

  programs.fish.enable = true;
  services.upower.enable = true;

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd ${config.programs.niri.package}/bin/niri-session";
        user = "greeter";
      };
    };
  };

  # Server
  services.tailscale.enable = true;
  networking.firewall.allowedUDPPorts = [ 41641 ];
  services.syncthing = {
    enable = true;
    user = "mysko";
    group = "users";
    dataDir = "/home/mysko";
    configDir = "/home/mysko/.config/syncthing";
  };

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.printing.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  services.jack = {
    jackd.enable = true;
  };

  users.users."mysko" = {
    isNormalUser = true;
    description = "mysko";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    ];
  };

  hjem.users.mysko = {
    enable = true;
    directory = "/home/mysko";
  };

  users.users.mysko.shell = pkgs.fish;

  programs.firefox.enable = true;
  programs.steam.enable = true;

  xdg.mime.enable = true;
  xdg.mime.defaultApplications = {
    "text/html" = "org.qutebrowser.qutebrowser.desktop";
    "x-scheme-handler/http" = "org.qutebrowser.qutebrowser.desktop";
    "x-scheme-handler/https" = "org.qutebrowser.qutebrowser.desktop";
    "x-scheme-handler/about" = "org.qutebrowser.qutebrowser.desktop";
    "x-scheme-handler/unknown" = "org.qutebrowser.qutebrowser.desktop";
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  programs.gamemode.enable = true;

  environment.systemPackages = with pkgs; [
    vim
    git
    npins

    # editor
    neovim
    vscode
    emacs-pgtk
    hugo

    direnv
    nix-direnv

    ripgrep
    coreutils
    zsh-autosuggestions

    # niri
    fuzzel
    xwayland-satellite
    papirus-icon-theme
    hyprlock

    kitty
    yazi
    sshfs
    cheese
    nwg-look
    pavucontrol
    wl-clipboard
    brightnessctl
    bluetui
    fastfetch
    unzip

    glide
    qutebrowser
    rbw
    freetube

    # social
    vesktop
    legcord

    # notes
    obsidian
    libreoffice

    # gaming
    prismlauncher

    # gamedev
    godot

    # editing
    gimp
    aseprite
    blender

    # music
    nicotine-plus
    kew
    feishin

    # etc
    texliveFull

    # school
  ];

  fonts.packages = with pkgs; [
     nerd-fonts.fira-code
     nerd-fonts.droid-sans-mono
     nerd-fonts.symbols-only
     nerd-fonts.space-mono
     noto-fonts-color-emoji
     font-awesome
     julia-mono
];

  system.stateVersion = "26.05";
}
