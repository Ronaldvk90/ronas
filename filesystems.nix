{ config, pkgs, lib, ... }:
{
  networking.hostId = (builtins.substring 0 8 (builtins.readFile "/etc/machine-id"));
  boot.zfs.devNodes = "/dev/disk/by-id";
  boot.zfs.forceImportRoot = false;
  boot.supportedFilesystems = [ "zfs" ];

  environment.systemPackages = with pkgs; [
    zfs
    btrfs-progs
    xfsprogs
    e2fsprogs
    dosfstools
  ];
}