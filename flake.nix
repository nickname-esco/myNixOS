{
  description = "Bahri's Flake!";

  inputs = {
    # NixOS 26.11
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # Home Manager 26.11
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Nixvim 26.11
    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Flatpak
    nix-flatpak.url = "github:gmodena/nix-flatpak";

    # Noctalia
    noctalia = {
      url = "github:noctalia-dev/noctalia/v4.7.7";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs: let
    system = "x86_64-linux";
    lib = inputs.nixpkgs.lib;
    pkgs = inputs.nixpkgs.legacyPackages.${system};

    username = "bahri";
    name = "Bahri";
  in {
    nixosConfigurations = {
      nixos = lib.nixosSystem {
        inherit system;

        specialArgs = {
          inherit inputs username name;
        };

        modules = [
          inputs.nix-flatpak.nixosModules.nix-flatpak
          ./hosts/nixos
        ];
      };
    };

    homeConfigurations = {
      bahri = inputs.home-manager.lib.homeManagerConfiguration {
        inherit pkgs;

        extraSpecialArgs = {
          inherit inputs username name;
        };

        modules = [
          ./home.nix
        ];
      };
    };
  };
}
