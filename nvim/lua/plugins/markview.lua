-- For `plugins/markview.lua` users.
return {
	"OXY2DEV/markview.nvim",
	lazy = false,

	-- Completion for `blink.cmp`
	-- dependencies = { "saghen/blink.cmp" },
	dependencies = {
		{ "nvim-tree/nvim-web-devicons", opts = {} },
		{
			"echasnovski/mini.icons",
			version = false,
			config = function()
				require("mini.icons").setup()
			end,
		},
	},
	opts = {
		preview = {
			icon_provider = "nvim-web-devicons", -- or "devicons" if you want to switch back
		},
	},
}
