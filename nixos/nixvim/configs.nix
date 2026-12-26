{ lib, ... }:
{
	colorschemes.nightfox = {
		enable = false;
		flavor = "duskfox";
	};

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
		showmode = false;
		signcolumn = "yes"; 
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
