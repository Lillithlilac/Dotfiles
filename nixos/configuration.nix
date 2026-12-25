# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{ config, pkgs, inputs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
			inputs.umbriel.nixosModules.default
    ];

  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "nixos"; # Define your hostname.
  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;
	networking.wireless.iwd.enable = true;
	networking.networkmanager.wifi.backend = "iwd";

  # Set your time zone.
  time.timeZone = "America/Los_Angeles";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };
  
  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."lielac" = {
    isNormalUser = true;
    description = "lielac";
    extraGroups = [ "networkmanager" "wheel" "input" ];
    packages = with pkgs; [
			yazi
			nicotine-plus
			kitty
			zathura
			firefox
			cmus
			texliveSmall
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
    useDefaultShell = false;
    shell = pkgs.zsh;
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;
  # List packages installed in system profile.
  environment.systemPackages = with pkgs; [
		ly
		niri
		wofi
		zsh
		neovim
		git
		zsh
		cava
		mpv
		noctalia
		libxcursor
		xwayland
		xwayland-satellite
		unzip
		starship
		inputs.sable.packages.${pkgs.stdenv.hostPlatform.system}.sable-desktop
  ];
	fonts.packages = with pkgs; [
		nerd-fonts.jetbrains-mono
	];
	nix.settings.experimental-features = [ "nix-command" "flakes" ];

  programs.umbriel.enable = true;

	programs.neovim = {
		enable = true;
		defaultEditor = true;
	};

	programs.niri.enable = true;
	programs.zsh = {
		enable = true;
		enableCompletion = true;
		autosuggestions.enable = true;
		syntaxHighlighting.enable = true;  
		ohMyZsh = {
			enable = true;
			plugins = [
				"git"
			];
		};
	};
	programs.steam = {
		enable = true;
	};
	programs.xwayland.enable = true;
	services.displayManager.ly.enable = true;
	programs.git = {
		enable = true;
	};
	xdg.portal = { 
		enable = true;
		extraPortals = [ pkgs.xdg-desktop-portal-termfilechooser ];
	};

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;
	hardware.enableRedistributableFirmware = true;
	hardware.bluetooth = {
	enable = true;
	settings = {
		General = {
			Name = "Hello";
			ControllerMode = "dual";
			FastConnectable = "true";
			Experimental = "true";
		};
		Policy = {
			AutoEnable = "true";
      };
    };
  };
  hardware.graphics.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;
  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  networking.firewall.allowedUDPPortRanges = [
		{ from = 50000; to = 65535; } 
	];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # Copy the NixOS configuration file and link it from the resulting system
  # (/run/current-system/configuration.nix). This is useful in case you
  # accidentally delete configuration.nix.
  # system.copySystemConfiguration = true;

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.05"; # Did you read the comment?

}
