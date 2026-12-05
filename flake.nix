{
  # nixConfig = {
  #   substituters = [ 
  #     "https://nix-cache.ru"
  #     "https://nix-community.cachix.org"
  #   ];
  #   extra-substituters = [
  #     "https://noctalia.cachix.org" 
  #     "https://nix-cache.ru/nix-community/" 
  #   ];
  #   extra-trusted-public-keys = [
  #     "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=" 
  #     "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
  #     "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
  #   ];
  # };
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
      url = "github:0xc000022070/zen-browser-flake";
    };

    zapret.url = "github:kartavkun/zapret-discord-youtube";

    superfile = {
      url = "github:yorukot/superfile";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    radmin-vpn-linux.url = "github:baptisterajaut/radmin-vpn-linux";

    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
    };
    nixvim = {
      url = "github:nix-community/nixvim";
    };
    hiddify.url = "github:grisha6167/hiddify-flake";
  };
  outputs = { nixvim, nixpkgs, home-manager, zapret, radmin-vpn-linux, ... }@inputs:
    let 
      system = "x86_64-linux";
      user = "iisusa";
      host = "nixos";
    
    in { 
      nixosConfigurations.${host} = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [ 
          ./configuration.nix 
          zapret.nixosModules.withTestTools
          ./modules/zapret.nix 
        ];
      };

      homeConfigurations.${user} = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.${system};
        extraSpecialArgs = {
          inherit inputs;
        };
        modules = [
          ./home.nix
          { nixpkgs.overlays = [ radmin-vpn-linux.overlays.default ]; }
        ];
      };
	  };
}
