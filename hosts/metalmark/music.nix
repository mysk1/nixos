{ config, lib, pkgs, ... }:

let
  beetsPkgs = import (fetchTarball "https://github.com/Nixos/nixpkgs/archive/nixos-25.05.tar.gz") {};
in

{
  #Navidrome
  services.navidrome = {
    enable = true;
    settings = {
      MusicFolder = "/srv/media/music";
      Address = "0.0.0.0";
      Port = 4533;
      ScanSchedule = "@every 15m";
    };
    openFirewall = true;
    };

  systemd.services.navidrome.serviceConfig.ReadWritePaths = [ "/srv/media/" ];

  # Soulseek
  services.slskd = {
    enable = true;
    environmentFile = "/var/lib/secrets/slskd.env";
    openFirewall = true; #Soulseek listening port is 50300
    domain = null;

    settings = {
      directories = {
        incomplete = "/srv/media/downloads/.incomplete";
        downloads = "/srv/media/downloads";
      };
      shares.directories = [ "/srv/media/music" ];
      soulseek = {
        description = "my homeserver slskd";
        listen_port = 50300;
      };
      web = {
        address = "0.0.0.0";
        port = 5030;
        url_base = "/";
      };
    };
  };

  systemd.services.slskd.serviceConfig.UMask = "0002";

  # Move Music Automatcally :3
  environment.systemPackages = [
   beetsPkgs.beets
  ];
  nixpkgs.config.permittedInsecurePackages = [
    "python3.13-beets-2.5.1"
  ];

  systemd.services.music-sort = {
    script = ''
      ${beetsPkgs.beets}/bin/beet import -q /srv/media/downloads
      ${pkgs.findutils}/bin/find /srv/media/downloads -type d -not -path "*/.incomplete*" -empty -delete
    '';
    serviceConfig.User = "ezra";
  };
  systemd.timers.music-sort = {
    wantedBy = [ "timers.target" ];
    timerConfig = {
      OnBootSec = "10m";
      OnUnitActiveSec ="10m";
    };
  };

  users.groups.media.members = [ "ezra" "slskd" "navidrome" "beets" ];
}
