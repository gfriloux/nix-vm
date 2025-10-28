{
  description = "Example Virtual Machine Configuration";
  inputs =  {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-cli = {
      url = "github:gfriloux/nix-cli";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    catppuccin.url = "github:catppuccin/nix";
  };
  outputs = { self, nixpkgs, home-manager, nix-cli, catppuccin }@ inputs: {
    nixosConfigurations = {
      # configuration for builidng qcow2 images
      build-qcow2-zfs = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./configuration.nix
          ./qcow.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.nix = {
              imports = [
                catppuccin.homeModules.catppuccin
                nix-cli.homeModules.default
                ./home/nix.nix
              ];
            };
            home-manager.users.root = {
              imports = [
                catppuccin.homeModules.catppuccin
                nix-cli.homeModules.default
                ./home/root.nix
              ];
            };
            home-manager.extraSpecialArgs = {inherit inputs;};
          }
        ];
      };
      build-qcow2-ext4 = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./configuration.nix
          ./qcow.ext4.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.nix = {
              imports = [
                catppuccin.homeModules.catppuccin
                nix-cli.homeModules.default
                ./home/nix.nix
              ];
            };
            home-manager.users.root = {
              imports = [
                catppuccin.homeModules.catppuccin
                nix-cli.homeModules.default
                ./home/root.nix
              ];
            };
            home-manager.extraSpecialArgs = {inherit inputs;};
          }
        ];
      };
    };
  };
}
