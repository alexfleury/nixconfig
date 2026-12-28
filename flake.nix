{
  description = ''
    Based on the https://code.m3ta.dev/m3tam3re structure.
  '';

  inputs = {

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    #flake-parts.url = "github:hercules-ci/flake-parts";

    import-tree.url = "github:vic/import-tree";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    nixpkgs-proton-pr = {
      url = "github:NixOS/nixpkgs/pull/589141/head";
      flake = false;
    };

    stylix = {
      url = "github:danth/stylix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    agenix,
    disko,
    home-manager,
    nixpkgs,
    nixpkgs-proton-pr,
    stylix,
    ...
  } @ inputs: let
    inherit (self) outputs;
    systems = [
      "aarch64-linux"
      "i686-linux"
      "x86_64-linux"
      "aarch64-darwin"
      "x86_64-darwin"
    ];
    forAllSystems = nixpkgs.lib.genAttrs systems;
  in {
    packages =
      forAllSystems (system: import ./packages nixpkgs.legacyPackages.${system});
    overlays = import ./overlays;
    homeModules = import ./modules/home-manager;
    nixosConfigurations = {
      quantumflower = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        modules = [
          ./hosts/quantumflower
          home-manager.nixosModules.home-manager
          stylix.nixosModules.stylix
          agenix.nixosModules.default
          {
            imports = [
              (builtins.toPath
                "${nixpkgs-proton-pr}/nixos/modules/programs/proton-vpn.nix")
            ];
          }
        ];
      };
      thinkflower = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        system = "x86_64-linux";
        modules = [
          ./hosts/thinkflower
          home-manager.nixosModules.home-manager
          stylix.nixosModules.stylix
          agenix.nixosModules.default
          disko.nixosModules.disko
          {
            imports = [
              (builtins.toPath
                "${nixpkgs-proton-pr}/nixos/modules/programs/proton-vpn.nix")
            ];
          }
        ];
      };
      tvflower = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs outputs;};
        system = "x86_64-linux";
        modules = [
          ./hosts/tvflower
          home-manager.nixosModules.home-manager
          stylix.nixosModules.stylix
          agenix.nixosModules.default
          disko.nixosModules.disko
        ];
      };
    };
    # Using standalone home-manager.
    #homeConfigurations = {
    #  "alex@quantumflower" = home-manager.lib.homeManagerConfiguration {
    #    pkgs = nixpkgs.legacyPackages."x86_64-linux";
    #    extraSpecialArgs = {inherit inputs outputs;};
    #    modules = [./home/alex/quantumflower.nix];
    #  };
    #};
  };
}
