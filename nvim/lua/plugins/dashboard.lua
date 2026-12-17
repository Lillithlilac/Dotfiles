return {
	{
		'nvimdev/dashboard-nvim',
		event = 'VimEnter',
		config = function()
			require('dashboard').setup {
				lazy = false
			}
		end,
		dependencies = { {'nvim-tree/nvim-web-devicons'}}
	}
}
