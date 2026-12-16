{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # Le démarrage
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Le noyau
  boot.kernelPackages = pkgs.linuxPackages;          # le LTS — la valeur par défaut
  # boot.kernelPackages = pkgs.linuxPackages_latest; # le dernier stable, pour le matériel trop neuf

  # L'identité
  networking.hostName = "atelier";
  networking.networkmanager.enable = true;

  # Le lieu et la langue
  time.timeZone = "Europe/Paris";
  i18n.defaultLocale = "fr_FR.UTF-8";
  console.keyMap = "fr";

  # Vous
  users.users.camille = {
    isNormalUser = true;
    description = "Camille";
    extraGroups = [ "wheel" "networkmanager" ];
  };

  # Le socle d'outils
  environment.systemPackages = with pkgs; [ git vim curl htop ];

  # L'accès distant
  services.openssh.enable = true;

  # Le swap, déclaré : une clé neuve à chaque démarrage
  swapDevices = [{
    device = "/dev/disk/by-partlabel/swap";
    randomEncryption.enable = true;
  }];

  system.stateVersion = "26.11";  # (déjà présent) — ne changera plus jamais — voir l'encadré
}
