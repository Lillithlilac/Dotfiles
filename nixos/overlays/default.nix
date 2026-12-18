{ config, pkgs, lib, ...}:

{
	nixkpgs.overlays = [
		(final: prev: {
				fastfetch-unwrapped = prev.fastfetch-unwrapped.overrideAttrs {
					buildInputs = (prev.buildInputs or []) ++ [ pkgs.lua5_5];
				};
			}		
		)
	];
}
