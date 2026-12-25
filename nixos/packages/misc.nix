{ config, pkgs, inputs, ... }:

{
  users.users."lielac".packages = with pkgs; [
		nicotine-plus
		firefox
		vesktop
		xdg-desktop-portal-termfilechooser
		bibata-cursors
		steam
		olympus
		prismlauncher
		bluetui
		btop
		fastfetch-lua
		lua5_5
		qbittorrent
	];
	environment.systemPackages = with pkgs; [
		ly
		niri
		wofi
		zsh
		#neovim
		git
		zsh
		noctalia
		libxcursor
		xwayland
		xwayland-satellite
		unzip
		starship
  ];
}
