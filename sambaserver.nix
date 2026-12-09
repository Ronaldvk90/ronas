{ config, pkgs, lib, ... }:

{
services.samba = {
  enable = true;
  openFirewall = true;
  settings = {
    global = {
      "include" = "/ronas/samba/smb.conf";
    };
  };
};

services.samba-wsdd = {
  enable = true;
  openFirewall = true;
};
systemd.services.samba.wantedBy = lib.mkForce [ ];
}