{ config, pkgs, inputs, ... }:

let
	dotfiles = "${config.home.homeDirectory}/Dotfiles";
in {
  # Home Manager needs a bit of information about you and the
  # paths it should manage.
  home.username = "lielac";
  home.homeDirectory = "/home/lielac";

	imports = [ inputs.nixvim.homeModules.nixvim ];
  # This value determines the Home Manager release that your
  # configuration is compatible with. This helps avoid breakage
  # when a new Home Manager release introduces backwards
  # incompatible changes.
  #
  # You can update Home Manager without changing this value. See
  # the Home Manager release notes for a list of state version
  # changes in each release.
  home.stateVersion = "26.11";
	
  # Let Home Manager install and manage itself.
  programs.home-manager.enable = true;

	home.packages = with pkgs; [
		cava
		mpv
		cmus
		kitty
		yazi
		zathura
	];

	programs.cava.enable = true; 

	programs.nixvim = {
		enable = true;
		defaultEditor = true;
		nixpkgs.source = inputs.nixpkgs;
		imports = [./nixvim];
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
#		"nvim" = {
#			source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/nvim";
#		};
		"yazi" = {
			source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/yazi";
		};
		"zathura" = {
			source = config.lib.file.mkOutOfStoreSymlink "${dotfiles}/zathura";
		};
	};
}
