require("no-status"):setup()
require("full-border"):setup {
	-- Available values: "plain", "rounded"
	set = "rounded",
}
require("starship"):setup({
    hide_flags = false,
    flags_after_prompt = true,
    -- Custom starship configuration file to use
    config_file = "~/.config/starship.toml",
    show_right_prompt = true,
    hide_count = false,
    count_separator = "",
})
require("bunny"):setup({
  hops = {
    { key = "/",						path = "/",											desc = "root"								},
    { key = "~",						path = "~",											desc = "Home"								},
    { key = "m",						path = "~/Music",								desc = "Music"							},
    { key = "M",						path = "~/Documents/Manga",			desc = "Manga"							},
  --{ key = { "d", "t" },		path = "~/Desktop",							desc = "Desktop"						},
    { key = { "D" },				path = "~/Documents",						desc = "Documents"					},
    { key = { "d" },				path = "~/Downloads",						desc = "Downloads"					},
    { key = { "L" },				path = "~/latex",								desc = "latex"							},
    { key = { "c", "c" },		path = "~/.config",							desc = "Config files"				},
    { key = { "c", "n" },		path = "~/.config/niri",				desc = "niri"								},
    { key = { "c", "N" },		path = "~/Dotfiles/nixos",			desc = "nix, <b-c> tho"			},
    { key = { "c", "v" },		path = "~/.config/nvim",				desc = "nvim"								},
    { key = { "c", "y" },		path = "~/.config/yazi",				desc = "yazi"								},
    { key = { "c", "d" },		path = "~/Dotfiles",						desc = "dotfiles"						},
    { key = { "l", "s" },		path = "~/.local/share",				desc = "Local share"				},
    { key = { "l", "b" },		path = "~/.local/bin",					desc = "Local bin"					},
    { key = { "l", "t" },		path = "~/.local/state",				desc = "Local state"				},
    { key = "n",						path = "~/Dotfiles/nixos",			desc = "NixOS config"				},
    -- key and path attributes are required, desc is optional
  },
  desc_strategy = "path", -- If desc isn't present, use "path" or "filename", default is "path"
  ephemeral = false, -- Enable ephemeral hops, default is true
  tabs = true, -- Enable tab hops, default is true
  notify = false, -- Notify after hopping, default is false
  fuzzy_cmd = "fzf", -- Fuzzy searching command, default is "fzf"
})
