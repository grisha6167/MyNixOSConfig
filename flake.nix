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
    niri-flake = {
      url = "github:sodiboo/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, ... }@inputs:
    let 
		system = "x86_64-linux";
		user = "iisusa";
		host = "nixos";
    
    in { 
		nixosConfigurations.${host} = nixpkgs.lib.nixosSystem {
			inherit system;
			modules = [ ./configuration.nix ];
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
