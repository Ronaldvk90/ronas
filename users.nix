{ config, pkgs, lib, ... }:

{
users.mutableUsers = true;
users.users.root.initialPassword = "ronas";
}