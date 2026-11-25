vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
})

require("mason").setup()
-- enables every mason-installed server automatically
require("mason-lspconfig").setup({
	ensure_installed = { "lua_ls" },
})

-- installed outside mason so they match the local toolchains
vim.lsp.enable({ "rust_analyzer", "clangd" })

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local map = function(lhs, rhs, desc) vim.keymap.set("n", lhs, rhs, { buffer = args.buf, desc = desc }) end

		-- same keys as gram
		map("gs", function() Snacks.picker.lsp_symbols() end, "file symbols")
		map("gS", function() Snacks.picker.lsp_workspace_symbols() end, "project symbols")

		map("gd", function() Snacks.picker.lsp_definitions() end, "definition")
		map("gD", function() Snacks.picker.lsp_declarations() end, "declaration")
		map("gy", function() Snacks.picker.lsp_type_definitions() end, "type definition")
		map("gI", function() Snacks.picker.lsp_implementations() end, "implementations")
		map("gai", function() Snacks.picker.lsp_incoming_calls() end, "incoming calls")
		map("gao", function() Snacks.picker.lsp_outgoing_calls() end, "outgoing calls")
	end,
})
