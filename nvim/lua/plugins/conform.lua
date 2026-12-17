return {
	{
		"stevearc/conform.nvim", -- Replace with the actual plugin name
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "ruff_format" },
				go = { "goimports-reviser", "goimports", "golines" },
				tex = { "latexindent" },
				bibtex = { "bibtex-tidy" },
				bash = { "shfmt", "shellcheck" },
				sh = { "shfmt", "shellcheck" },
				zsh = { "shfmt", "shellcheck" },
				-- css = { "stylelint", "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				yml = { "yamlfmt" },
			},
			format_on_save = {
				timeout_ms = 500,
				lsp_fallback = true,
			},
		},
		config = function(_, opts)
			require("conform").setup(opts)
		end,
	},
}
