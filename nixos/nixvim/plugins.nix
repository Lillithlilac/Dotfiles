{ lib, config, pkgs, ... }:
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
			settings = {
				file_ignore_patterns = [
					"^.git/"
					"*.db"
					"*.db.lock"
					"*.aux"
					"*.fdb_latexmk"
					"*.fls"
					"*.log"
				];
			};
		};

		transparent = {
			enable = true;
		};

		vimtex = {
			enable = true;
			texlivePackage = pkgs.tex;
			settings = {
				compiler_method = "latexmk";
				compiler_engine = "xelatex";
				compiler_latexmk = {
					options = [
						"-synctex=0"
						"-interaction=nonstopmode"
						"-file-line-error"
					];
				};
				view_method = "zathura";
				syntax = "disabled";
			};
		};

	};
}
