{ lib, ... }:
{
	# colorschemes = {
	# 	nightfox = {
	# 		enable = true;
	# 		flavor = "duskfox";
	# 	};
	# };
	colorschemes.dracula.enable = true;

	clipboard = { 
		register = "unnamedplus";
		providers = {
			wl-copy.enable = true;
		};
	};

	opts = {
		tabstop = 2;      	
		softtabstop = 2;
		shiftwidth = 2;
		autoindent = true;
		number = true;
		termguicolors = true;
		foldlevel = 99;
		foldlevelstart = 99;
	};

	lsp = {
		completion.enable = true;
		servers = {
			nixd = {
				enable = true;	
			};
		};
	};

	globals = {
		mapleader = " ";
		maplocalleader = " ";
	};
}
