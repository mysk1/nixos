{ config, lib, pkgs, ... }:

{
  options.hjemSettings.doom.enable = lib.mkEnableOption "doom emacs config";

  config = lib.mkIf config.hjemSettings.doom.enable {
    hjem.users.mysko = {
      packages = [
        pkgs.emacs-pgtk
        pkgs.texliveFull
        pkgs.ripgrep
        pkgs.coreutils
      ];
      files = {
      ".config/doom/init.el".source = toString ./init.el;
      ".config/doom/config.el".source = toString ./config.el;
      ".config/doom/packages.el".source = toString ./packages.el;
      ".config/doom/themes/doom-mysko-theme.el".source = toString ./doom-mysko-theme.el;
      };
    };
  };
}
