{ config, pkgs, lib, ... }:

{
  imports =
    [ 
      ./hardware-configuration.nix
      ./headscale.nix
      ./music.nix
      ./caddy.nix
      ./vaultwarden.nix
      ./org.nix
      ./minecraft.nix
      ../../common/default.nix
    ];

  hardware.graphics.enable = true;
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/nvme0n1";
  boot.loader.grub.useOSProber = true;

  networking.hostName = "metalmark";

  networking.networkmanager.enable = true;

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  programs.fish.enable = true;
  users.defaultUserShell = pkgs.fish;

  users.users.ezra = {
    isNormalUser = true;
    description = "Ezra";
    extraGroups = [ "networkmanager" "wheel" ];
  };

  nixpkgs.config.allowUnfree = true;

  #Power Consumption
  services.tlp = {
    enable = true;
    settings = {
      CPU_SCALING_GOVERNOR_ON_AC = "powersave";
      CPU_ENERGY_PERF_POLICY_ON_AC = "power";
    };
  };

  powerManagement.powertop.enable = true;

  environment.systemPackages = [
   pkgs.starship
   pkgs.llama-cpp-vulkan
  ];

  fonts.packages = with pkgs; [
   nerd-fonts.jetbrains-mono
  ];

  system.stateVersion = "25.11";

}
