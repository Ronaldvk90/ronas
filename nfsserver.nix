{ config, pkgs, lib, ... }:

{
  services.nfs.server.enable = true;
  services.nfs.server.exports = builtins.readFile /ronas/nfs/exports;

  networking.firewall = {
    allowedTCPPorts = [ 2049 ];
    allowedUDPPorts = [ 2049 ];
  };
}