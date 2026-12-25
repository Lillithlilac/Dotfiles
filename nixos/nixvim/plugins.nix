{ lib, ... }:
{
	dependencies = {
		ripgrep.enable = true;
	};

	plugins = {

		treesitter = {
			enable = true;
			highlight.enable = true;
			indent.enable = true;
			folding.enable = true;
		};

		lspconfig.enable = true;
		
		dashboard = {
			enable = true;
			autoLoad = true;
			settings = import ./dashboard.nix;
		};
		
		telescope = {
			enable = true;
			keymaps = {
				"<leader>ff" = {
					action = "find_files";
					options = {
						desc = "Telescope find Files";
					};
				};
				"<leader>fg" = "live_grep";
			};
		};

		transparent = {
			enable = true;
		};
	};
}
