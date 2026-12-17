return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	build = ":TSUpdate",
	config = function()
		local treesitter = require("nvim-treesitter")
		treesitter.install({ "lua", "rust", "toml", "zig" })

		local function start(buf, lang)
			if vim.treesitter.query.get(lang, "highlights") then
				vim.treesitter.start(buf, lang)
			end
			if vim.treesitter.query.get(lang, "indents") then
				vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end
		end

		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				local lang = vim.treesitter.language.get_lang(args.match)
				if not lang then
					return
				end
				if vim.treesitter.language.add(lang) then
					start(args.buf, lang)
				elseif vim.list_contains(treesitter.get_available(), lang) then
					treesitter.install(lang):await(vim.schedule_wrap(function()
						if vim.api.nvim_buf_is_valid(args.buf) and vim.treesitter.language.add(lang) then
							start(args.buf, lang)
						end
					end))
				end
			end,
		})
	end,
	--config = function()
	--	vim.cmd("colorscheme rose-pine")
	--end,
}
