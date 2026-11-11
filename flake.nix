{
    description = "sweetNix flake";
    inputs = {
    	nixpkgs.url = "nixpkgs/nixos-26.05";
		nixpkgsUnstable.url = "nixpkgs/nixos-unstable";
    	home-manager = {
	   		url = "github:nix-community/home-manager/release-26.05";
	   		inputs.nixpkgs.follows = "nixpkgs";
		};
		mangowm = {
			url = "github:mangowm/mango";
			inputs.nixpkgs.follows = "nixpkgsUnstable";
		};

		textfox = {
		 	url = "github:adriankarlen/textfox";
		};
		
		lanzaboote = {
			url = "github:nix-community/lanzaboote/v1.1.0";
			inputs.nixpkgs.follows = "nixpkgsUnstable";
		};
		noctalia = {
			url = "github:noctalia-dev/noctalia";
			inputs.nixpkgs.follows = "nixpkgs";
		};
		nixFlatpak = {
		url = "github:gmodena/nix-flatpak/?ref=v0.8.0";
		};
	};
    outputs = { self, nixpkgs, home-manager, nixpkgsUnstable, mangowm, lanzaboote, nixFlatpak, ...}@inputs:
    let
	system = "x86_64-linux";
       pkgsUnstable = import nixpkgsUnstable { inherit system; config.allowUnfree = true; };
    in

    {
	nixosConfigurations.sweetNix = nixpkgs.lib.nixosSystem {
	    inherit system;
	    specialArgs = { inherit pkgsUnstable mangowm;};
	    modules = [
		./configuration.nix
		./nixModules/mango.nix
		home-manager.nixosModules.home-manager
		mangowm.nixosModules.mango
		nixFlatpak.nixosModules.nix-flatpak
		lanzaboote.nixosModules.lanzaboote
		{
		    home-manager = {
			useGlobalPkgs = true;
			useUserPackages = true;
			users.dummy = import ./home.nix;
			backupFileExtension = "backup";
			extraSpecialArgs = { inherit pkgsUnstable; inherit inputs;};
		    };
		}
	    ];
	};
    };
}
