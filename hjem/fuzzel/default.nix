{ config, lib, pkgs, ... }:

{
  options.hjemSettings.fuzzel.enable = lib.mkEnableOption "my fuzzel config";

  config = lib.mkIf config.hjemSettings.fuzzel.enable {
    hjem.users.mysko = {
      packages = [
        pkgs.fuzzel
      ];
      files.".config/fuzzel/fuzzel.ini" = {
        generator = lib.generators.toINI {};

        value = {
        main = {
          dpi-aware=false;
          icon-theme="Papirus-Dark";
          width=40;
          font="SapceMono Nerd Font:size13";
          line-height=20;
          fields="name,generic,comment,categories,filename,keywords";
          terminal="kitty -e";
          show-actions=true;
          exit-on-keyboard-focus-loss=false;

          vertical-pad=5;
          horizontal-pad=10;
        };
        colors = {
          background="13151df0";
          selection= "86cdedfa";
          text=      "9aaacffa";
          border=    "222534fa";
        };
        border = {
          radius=1;
          width=1;
        };
          dmenu.exit-immediately-if-empty=true;
        };
      };
    };
  };
}
