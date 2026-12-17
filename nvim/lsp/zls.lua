---@brief
--- https://github.com/zigtools/zls
---
--- Zig LSP implementation + Zig Language Server

local function on_attach(client, bufnr)
	print("zls Language Server attached to buffer " .. bufnr)
end

---@type vim.lsp.Config
return {
	cmd = { "zls" },
	filetypes = { "zig", "zir" },
	settings = {
		zls = {
			enable_autocomplete = true,
			enable_snippets = true,
			enable_diagnostics = true,
			semantic_tokens = "partial",
			enable_build_on_save = true,
			build_on_save_dir = ".", -- or your Zig project root
		},
	},
	root_markers = { "zls.json", "build.zig", ".git" },
	workspace_required = false,
	on_attach = on_attach,
}
