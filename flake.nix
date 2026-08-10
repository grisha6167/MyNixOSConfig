{
  description = "A very basic flake";

  inputs = {

    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";

    home-manager = {
    	url = "github:nix-community/home-manager";
	    inputs.nixpkgs.follows = "nixpkgs";
    };

    lazyvim = {
	    url = "github:pfassina/lazyvim-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
        url = "github:youwen5/zen-browser-flake";
        inputs.nixpkgs.follows = "nixpkgs";
    };

    zapret.url = "github:kartavkun/zapret-discord-youtube";
  };

  outputs = { nixpkgs, home-manager, zen-browser, zapret, ... }@inputs:
    let 
      system = "x86_64-linux";
      user = "iisusa";
      host = "nixos";
    
    in { 
      nixosConfigurations.${host} = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [ ./modules/configuration.nix zapret.nixosModules.default ./modules/zapret.nix ];
        };

      homeConfigurations.${user} = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};
        extraSpecialArgs = {
          inherit inputs;
        };
        modules = [
        ./home-manger/home.nix
        ];
      };
	  };
}
