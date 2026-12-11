{
  description = "Ronas NAS";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  disko = {
    url = "github:nix-community/disko";
    inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, disko, ... }: {

    nixosConfigurations.ronas = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";

      modules = [
        ./avahi.nix
        ./enable-flakes.nix
        #./filesystems.nix
        #./lemp.nix
        ./mapstructure.nix
        ./network.nix
        ./nfsserver.nix
        ./sambaserver.nix
        ./systemdboot.nix
        ./systemstate.nix
        ./unfree.nix
        ./users.nix
        ./disk.nix
        ./ttyd.nix
        ./qemu-guest-agent.nix
        ./incus-agent.nix
        disko.nixosModules.disko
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
