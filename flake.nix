{
  description = "Ronas NAS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
  };

  outputs = { self, nixpkgs, ... }: {

    nixosConfigurations.ronas = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./avahi.nix
        ./enable-flakes.nix
        #./filesystems.nix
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

    nixosConfigurations.ronas-installer =
      nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        modules = [
          "${nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"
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