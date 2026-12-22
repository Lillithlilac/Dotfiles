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
			specialArgs = { inherit inputs; };
			modules = [
				./configuration.nix
				./vpn.nix
				(import ./overlays)
			];
		};
	}; 
}
