{ config, lib, pkgs, ... }:

{
  # Org Hosting
  systemd.tmpfiles.rules = [
    "d /var/lib/org-notes 0770 caddy caddy -"
  ];

  services.syncthing = {
    enable = true;
    user = "caddy";
    group = "caddy";
    dataDir = "/var/lib/org.notes";
    configDir = "/var/lib/syncthing-config";
    settings = {
      devices.laptop.id = "KPVVAHQ-PSQIIU5-5HNJUHB-BKGUNS3-OBQ75JU-F2WGEF2-OB7YSEX-MEC3DAO";
      folders."org-notes" = {
      path = "/var/lib/org-notes";
      devices = [ "laptop" ];
      };
    };
  };
}
