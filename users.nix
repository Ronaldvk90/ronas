{ config, pkgs, lib, ... }:

{
  services.userborn = {
    enable = true;
    passwordFilesLocation = "/ronas/users";
  };
  
  users.users.root.initialPassword = "ronas";
}