vim.diagnostic.config({
	virtual_text = {
		current_line = false,
		source = "if_many",
	},
	virtual_lines = { current_line = true },
	severity_sort = true,
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "✗",
			[vim.diagnostic.severity.WARN] = "\u{f111}",
			[vim.diagnostic.severity.INFO] = "i",
			[vim.diagnostic.severity.HINT] = "\u{f0336}",
		},
		numhl = {
			[vim.diagnostic.severity.ERROR] = "DiagnosticError",
			[vim.diagnostic.severity.WARN] = "DiagnosticWarn",
		},
	},
})

vim.keymap.set("n", "<leader>d", function() Snacks.picker.diagnostics_buffer() end, { desc = "file diagnostics" })
vim.keymap.set("n", "<leader>D", function() Snacks.picker.diagnostics() end, { desc = "project diagnostics" })
