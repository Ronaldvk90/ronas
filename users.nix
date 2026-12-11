{ config, pkgs, lib, ... }:

{
users.mutableUsers = true;
users.users.root.initialPassword = "ronas";

#   services.userborn = {
#     enable = true;
#     passwordFilesLocation = "/ronas/users";
#   };
  
#   users.users.root.initialPassword = "ronas";
}