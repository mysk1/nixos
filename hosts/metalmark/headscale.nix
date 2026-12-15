{ config, lib, pkgs, ... }:

{
  services.tailscale.enable = true;

  services.headscale = {
    enable = true;
    settings = {
      server_url = "https://headscale.mysko.blog";
      dns = {
        magic_dns = true;
        base_domain = "vpn.home";
        nameservers.global = [ "1.1.1.1" "8.8.8.8" ];
      };
      listen_addr = "127.0.0.1:8080";
    };
  };

  #DDNS
  services.ddclient = {
    enable = true;
    interval = "5min";
    configFile = "/etc/ddclient/ddclient.conf";
  };

  #SSH
  services.openssh = {
    enable = true;
    listenAddresses = [
      { addr = "0.0.0.0"; port = 22; }
    ];
    settings = {
      PasswordAuthentication = true;
      PermitRootLogin = "no";
    };
  };

  networking.firewall = {
     enable = true;
     allowedTCPPorts = [ 22 80 443 25565 4533 5030 ];
     trustedInterfaces = [ "tailscale0" ];
  };
}
