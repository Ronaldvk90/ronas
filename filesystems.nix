{ config, pkgs, lib, ... }:
{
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