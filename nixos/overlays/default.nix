{ config, pkgs, lib, ...}:

{
	nixpkgs.overlays = [
		(final: prev: rec {
			fastfetch-lua-unwrapped = prev.callPackage (import ../vendor/fastfetch-unwrapped/package.nix) { };
			fastfetch-lua = prev.fastfetch.override { fastfetch-unwrapped = fastfetch-lua-unwrapped; };
		})
	];
}
