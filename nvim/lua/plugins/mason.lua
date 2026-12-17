return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup({
				ui = {
					icons = {
						package_installed = "✓",
						package_pending = "➜",
						package_uninstalled = "✗",
					},
				},
			})
		end,
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "williamboman/mason.nvim" },
		config = function()
			require("mason-tool-installer").setup({
				ensure_installed = {
					"stylua", -- Lua formatter
					--"black",             -- Python formatter
					--"isort",             -- Python import sorter
					-- "ruff", -- Python formatter
					"goimports", -- Go formatter
					"goimports-reviser", -- Go tool
					"golines", -- Go formatter
					"latexindent", -- LaTeX formatter
					"bibtex-tidy", -- BibTeX formatter
				},
				auto_update = true, -- Automatically update tools
			})
		end,
	},
}
