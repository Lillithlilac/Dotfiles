{ config, pkgs, lib, ...}@inputs:

{
	nixpkgs.overlays = [
		(final: prev: rec {
			fastfetch-lua-unwrapped = prev.callPackage (import ../vendor/fastfetch-unwrapped/package.nix) { };
			fastfetch-lua = prev.fastfetch.override {
				fastfetch-unwrapped = fastfetch-lua-unwrapped; 
				extraRuntimeDependencies = (prev.extraRuntimeDependencies or []) ++ [prev.lua5_5];
			};
			sable-desktop = prev.callPackage ./inputs.sable.packages.x84_64-linux.sable-desktop.nix { };

			tex = (final.texliveMedium.withPackages (
				ps: with ps; [
					tikz-cd
					quiver
					polynom
					siunitx
					titlesec
					latex-uni8
					tcolorbox
					rsfs
					xcolor
					spath3
					mnsymbol
					pgfplots
				]
			));
		})
	];
}
