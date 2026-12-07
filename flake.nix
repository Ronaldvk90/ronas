{
  description = "Ronas Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

outputs = { self, nixpkgs, ... }:

############### Output modules ##################################################

nixosConfigurations = {

  ronas =
    nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./avahi.nix
        ./enable-flakes.nix
        ./filesystems.nix
        ./lemp.nix
        ./mapstructure.nix
        ./network.nix
        ./nfsserver.nix
        ./sambaserver.nix
        ./systemdboot.nix
        ./systemstate.nix
        ./unfree.nix
        ./users.nix
        ];
      };
    };
}
