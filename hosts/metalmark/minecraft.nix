{ config, lib, pkgs, ... }:

let
  fabricLauncher = pkgs.fetchurl {
    url = "https://meta.fabricmc.net/v2/versions/loader/1.21.1/0.20.1/1.1.2/server/jar";
    hash = "sha256-djjcae8s7LJ9HP8aGwpuLDztfs4AANWEA5o/ThOGEjw=";
  };
  in
{
  services.minecraft-server = {
    enable = true;
    eula = true;
    declarative = true;
    jvmOpts = lib.concatStringsSep " " [
  "-Xms10G" "-Xmx10G"
  "-XX:+UseZGC" "-XX:+ZGenerational"
  "-XX:+AlwaysPreTouch"
];

    package = pkgs.writeShellScriptBin "minecraft-server" ''
      exec ${pkgs.jdk21_headless}/bin/java "$@" -jar ${fabricLauncher} nogui
    '';

     serverProperties = {
       motd = "meow!\nmysko's server";
       max-players=10;
     };
  };
}
