{ config, lib, pkgs, ... }:

{
  # Vaultwarden
  services.vaultwarden = {
    enable = true;
    environmentFile = "/var/lib/secrets/vaultwarden.env";
    backupDir = "/var/local/vaultwarden/backup";

    config = {
      DOMAIN = "https://vault.mysko.blog";
      SIGNUPS_ALLOWED = true;
      ROCKET_ADDRESS = "127.0.0.1";
      ROCKET_PORT = 8222;
      };
  };
}
