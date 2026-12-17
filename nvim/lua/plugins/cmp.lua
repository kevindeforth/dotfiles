local disabled_filetypes = { "markdown", "text" }
return {
	-- Core plugins
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"neovim/nvim-lspconfig", -- LSP support
			"hrsh7th/cmp-nvim-lsp", -- LSP source for nvim-cmp
			"hrsh7th/cmp-buffer", -- Buffer source for nvim-cmp
			"hrsh7th/cmp-path", -- Path source for nvim-cmp
			"hrsh7th/cmp-cmdline", -- Command-line source for nvim-cmp
			"hrsh7th/vim-vsnip", -- Snippet engine
			"hrsh7th/cmp-vsnip", -- VSnip source for nvim-cmp
		},
		config = function()
			local cmp = require("cmp")

			cmp.setup({
				enabled = function()
					local ft = vim.bo.filetype
					for _, v in ipairs(disabled_filetypes) do
						if ft == v then
							return false
						end
					end
					return true
				end,
				snippet = {
					expand = function(args)
						vim.fn["vsnip#anonymous"](args.body) -- For `vsnip` users.
					end,
				},
				mapping = cmp.mapping.preset.insert({
					["<C-b>"] = cmp.mapping.scroll_docs(-4),
					["<C-f>"] = cmp.mapping.scroll_docs(4),
					["<C-Space>"] = cmp.mapping.complete(),
					["<C-e>"] = cmp.mapping.abort(),
					["<CR>"] = cmp.mapping.confirm({ select = true }), -- Confirm the selection.
				}),
				sources = cmp.config.sources({
					{ name = "nvim_lsp" },
					{ name = "vsnip" }, -- For vsnip users.
				}, {
					{ name = "buffer" },
				}),
			})

			-- Set configuration for specific filetypes (optional).
			cmp.setup.filetype("gitcommit", {
				sources = cmp.config.sources({
					{ name = "git" },
				}, {
					{ name = "buffer" },
				}),
			})

			-- Use buffer source for `/` and `?`
			cmp.setup.cmdline({ "/", "?" }, {
				mapping = cmp.mapping.preset.cmdline(),
				sources = {
					{ name = "buffer" },
				},
			})

			-- Use cmdline & path source for `:`
			cmp.setup.cmdline(":", {
				mapping = cmp.mapping.preset.cmdline(),
				sources = cmp.config.sources({
					{ name = "path" },
				}, {
					{ name = "cmdline" },
				}),
			})

			-- Set up LSP capabilities
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			--local lspconfig = require("lspconfig")

			---- Replace `<YOUR_LSP_SERVER>` with the name of your LSP server
			--lspconfig["texlab"].setup({
			--    capabilities = capabilities,
			--})
		end,
	},
}
