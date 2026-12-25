{
  description = "Base Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		# sable = {
		# 	url = "git+https://git.sable.moe/SableClient/sable-next";
		# 	inputs.nixpkgs.follows = "nixpkgs";
		# };   
		home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
		# umbriel = {
		# 	url = "github:noctalia-dev/umbriel";
		# 	inputs.nixpkgs.follows = "nixpkgs";
		# };
		nixvim = {
			url = "github:nix-community/nixvim";
			inputs.nixpkgs.follows = "nixpkgs";
		};
	};

  outputs = { self, nixpkgs, ... }@inputs: {
		nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
			# specialArgs = { inherit inputs; };
			modules = [
				./configuration.nix
				./vpn.nix
				./packages
				./overlays

				inputs.home-manager.nixosModules.home-manager
          {
						home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.lielac = ./home.nix;
          }
			];
		};
	}; 
}
