{ config, lib, pkgs, ... }:

{
  options.hjemSettings.niri.enable = lib.mkEnableOption "niri";

  config = lib.mkIf config.hjemSettings.niri.enable {
    hjem.users.mysko.files = {
      ".config/niri/config.kdl".source = toString ./config.kdl;
    };
  };
}
