{ config, lib, pkgs, ... }:

let
  fabricLauncher = pkgs.fetchurl {
    url = "https://meta.fabricmc.net/v2/versions/loader/1.21.1/0.20.1/1.1.2";
    hash = pkgs.lib.fakeHash;
  };
  in
{
  services.minecraft-server = {
    enable = true;
    eula = true;
    declarative = true;
    jvm0pts = "-Xms2G -Xmx4G";

    package = pkgs.writeShellScriptBin "minecraft-server" ''
      exec ${pkgs.jdk21_headless}/bin/java "$@" -jar ${fabricLauncher} nogui
    '';

     serverProperties = {
       motd = "my fabric server!";
       max-players=10;
     };
  };
}
