{
  description = "Base Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
		sable = {
			url = "git+https://git.sable.moe/SableClient/sable-next";
			inputs.nixpkgs.follows = "nixpkgs";
		};   
	};

  outputs = { self, nixpkgs, ... }@inputs: {
		nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
		system = "x84_86-linux";
		specialArgs = { inherit inputs; };
			modules = [
				./configuration.nix
				(import ./overlays)
			];
		};
	}; 
}
