{ config, lib, pkgs, ... }:

{
  #Reverse Proxy
  services.caddy = {
   enable = true;
   environmentFile = "/var/lib/secrets/caddy.env";
   dataDir = "/var/lib/caddy";
   package = pkgs.caddy.withPlugins {
     plugins = [ "github.com/mholt/caddy-webdav@v0.0.0-20260127042217-fa2f366b0d75" ];
     hash = "sha256-NEGK9v4p7um5UWZLQ9ckz3UdRaIFrc1tqMkBKdm+sbo=";
   };
   globalConfig = ''
     order webdav before file_server
   '';
   virtualHosts = {
     "headscale.mysko.blog".extraConfig = ''
        reverse_proxy 127.0.0.1:8080
     '';
     "vault.mysko.blog".extraConfig = ''
        tls internal
        reverse_proxy 127.0.0.1:8222
     '';
     "org.mysko.blog".extraConfig = ''
        encode gzip
         handle /dav/* {
          basic_auth {
           ezra {$ORG_AUTH_HASH}
          }
          webdav {
            root /var/lib/org-notes
            prefix /dav
          }
        }
        handle {
          root * /var/www/organice
          try_files {path} /index.html
          file_server
        }
     '';
   };
 };

 security.pki.certificateFiles = [
   ../../common/root.crt
 ];
}
