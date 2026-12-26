{ lib, config, pkgs, ... }:
{
	dependencies = {
		ripgrep.enable = true;
	};

	plugins = {

		lualine = {
			enable = true;
			settings = import ./lualine.nix;
		};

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
			lazyLoad.enable = false;
			settings = {
				extra_groups.__raw = ''
						function()
							local extra = {
								"StatusLineBackground",
								"floatShadow",
								"floatShadowThrough",
							}
							local all_groups = vim.fn.getcompletion("", "highlight")
							
							for _, group in ipairs(all_groups) do
								-- Example: match any highlight group containing "Float" or "Telescope"
								if group:match("lualine_[c,x,y]") or group:match("lualine_transitional_lualine_b") then
									table.insert(extra, group)
								end
							end
							
							return extra
						end,
					''; 
					# "StatusLineBackground"
					# "floatShadow"
					# "floatShadowThrough"
					# "lualine_c_normal"
					# "lualine_c_insert"
					# "lualine_c_visual"
					# "lualine_c_replace"
					# "lualine_c_command"
					# "lualine_c_inactive"
					# "lualine_c_terminal"
					# "lualine_transitional_lualine_b_normal_to_lualine_c_normal"
					# "lualine_transitional_lualine_b_insert_to_lualine_c_insert"
					# "lualine_transitional_lualine_b_visual_to_lualine_c_visual"
					# "lualine_transitional_lualine_b_command_to_lualine_c_command"
			};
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

	extraPlugins = [
		(pkgs.vimUtils.buildVimPlugin {
			name = "yuyuko";
			src = pkgs.fetchFromGitHub {
					owner = "Enonya";
					repo = "yuyuko.vim";
					rev = "8ff073aa738aa9227169e776bb94f2b6be4499ca";
					hash = "sha256-BbIXLsNtI4qDFjc3jxOLK6dQ38lV661/C1L71Omvs2Q";
			};
		})
	];
  
	colorscheme = "yuyuko";
}
