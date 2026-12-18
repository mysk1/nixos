{ config, lib, pkgs, ... }:

{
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

  environment.systemPackages = [
    pkgs.fuzzel
    pkgs.xwayland-satellite #so x11 apps can run normal
    pkgs.papirus-icon-theme
    pkgs.hyprlock
    pkgs.
    pkgs.kitty
    pkgs.yazi
    pkgs.sshfs
    pkgs.cheese
    pkgs.nwg-look
    pkgs.
    pkgs.pavucontrol
    pkgs.wl-clipboard
    pkgs.brightnessctl
    pkgs.bluetui
    pkgs.
    pkgs.fastfetch
  ];
}
