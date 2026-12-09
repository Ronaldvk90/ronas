{ config, pkgs, lib, ... }:

{
  services.nfs.server.enable = true;
  systemd.services.nfs-server.wantedBy = lib.mkForce [ ];
  
  networking.firewall = {
    allowedTCPPorts = [ 2049 ];
    allowedUDPPorts = [ 2049 ];
  };
}