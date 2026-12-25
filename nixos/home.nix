{ config, pkgs, inputs, ... }:

let
	dotfiles = "${config.home.homeDirectory}/Dotfiles";
in {
  home.username = "lielac";
  home.homeDirectory = "/home/lielac";
  home.stateVersion = "26.11";

  programs.home-manager.enable = true;

	imports = [ 
		inputs.nixvim.homeModules.nixvim
	];
	programs.git = {
		enable = true;
		settings = {
			user.name = "lielac";
			user.email = "lilly@invisibility.com";
		};
	};
	home.packages = with pkgs; [
		cava
		mpv
		cmus
		kitty
		yazi
		zathura
		latexrun
		tex
	];

	programs.cava.enable = true; 

	programs.nixvim = {
		enable = true;
		defaultEditor = true;
		nixpkgs.source = inputs.nixpkgs;
		imports = [
			./nixvim
			./overlays
		];
	};

	xdg.configFile = {
		"cava" = {
			source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/cava";
		};
		"mpv" = {
			source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/mpv";
		};
		"cmus" = {
			source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/cmus";
		};
		"kitty" = {
			source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/kitty";
		};
		"yazi" = {
			source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/yazi";
		};
		"zathura" = {
			source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/zathura";
		};
	};
}
