{ config, lib, pkgs, ... }:

{
  imports = [../../hjem];

  hjem.users.mysko = {
    enable = true;
    directory = "/home/mysko";
  };

  hjemSettings = {
    doom.enable = true;
    fuzzel.enable = true;
    niri.enable = true;
  };
}
