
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
      ./hjem.nix
      ./niri.nix
      ../../common/default.nix
    ];

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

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

  nix.settings.experimental-features = ["nix-command"];

  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  # Flatpak
  services.flatpak.enable = true;
  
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

  programs.nh = {
    enable=true;
    clean={
      enable=true;
      extraArgs="--keep-since 7d --keep 5";
    };
  };

  users.users."mysko" = {
    isNormalUser = true;
    description = "mysko";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    ];
  };

  users.users.mysko.shell = pkgs.fish;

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
    direnv
    nix-direnv
    rbw

    #applications
    vscode
    glide
    qutebrowser
    freetube
    vesktop
    obsidian
    libreoffice

    # gaming
    prismlauncher

    # gamedev
    godot
    gimp
    aseprite
    blender

    #music
    nicotine-plus
    kew
    feishin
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
