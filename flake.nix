{
  
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs @ { self, nixpkgs, nixpkgs-unstable, home-manager, ... }:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";

        specialArgs = {

	  inherit inputs;

	  pkgs-unstable = nixpkgs-unstable.legacyPackages.x86_64-linux;
	};

	modules = [
	  ./configuration.nix

	  # Home Manager
	  home-manager.nixosModules.home-manager

	  {
	    home-manager.useGlobalPkgs = true;
	    home-manager.useUserPackages = true;

	    home-manager.users.montony = import ./home.nix;
	  }
	];
      };
      
      homeConfigurations.montony = home-manager.lib.homeManagerConfiguration {
        pkgs = import nixpkgs { system = "x86_64-linux"; };

	modules = [
	./home.nix

	{
	  home.username = "montony";
	  home.homeDirectory = "/home/montony";

	  home.stateVersion = "25.11";
	}
	];
      };
    };
}
