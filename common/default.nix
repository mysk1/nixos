{ config, lib, pkgs, ... }:

{
  time.timeZone = "America/New_York";
  i18n.defaultLocale = "en_US.UTF-8";

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  nix.settings.experimental-features = ["nix-command"];

  programs.nh = {
    enable=true;
    clean={
      enable=true;
      extraArgs="--keep-since 7d --keep 5";
    };
  };

  environment.systemPackages = [
    pkgs.vim
    pkgs.neovim
    pkgs.npins
    pkgs.yazi
    pkgs.git
    pkgs.unzip
  ];
}
