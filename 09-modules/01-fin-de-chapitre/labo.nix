{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [ tree ];

  time.timeZone = lib.mkDefault "UTC";
}
