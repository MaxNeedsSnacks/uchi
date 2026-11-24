vim.pack.add({
	"https://github.com/lewis6991/gitsigns.nvim",
})

local gitsigns = require("gitsigns")

gitsigns.setup({
	-- i prefer gutter lines to symbols (which are used by diagnostics already anyways)
	signs = {
		add = { text = "▎" },
		change = { text = "▎" },
		changedelete = { text = "▎" },
		untracked = { text = "▎" },
		delete = { text = "▁" },
		topdelete = { text = "▔" },
	},
	current_line_blame = true,

	on_attach = function(buf)
		local key = function(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = desc }) end

		key("n", "]h", function() gitsigns.nav_hunk("next") end, "next hunk")
		key("n", "[h", function() gitsigns.nav_hunk("prev") end, "previous hunk")
		key("n", "]H", function() gitsigns.nav_hunk("last") end, "last hunk")
		key("n", "[H", function() gitsigns.nav_hunk("first") end, "first hunk")

		key("n", "gH", gitsigns.reset_hunk, "reset hunk")
		key("x", "gH", function() gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") }) end, "reset selected")
		key("n", "<leader>go", gitsigns.preview_hunk_inline, "show hunk changes inline")
		key({ "o", "x" }, "ih", gitsigns.select_hunk, "inside hunk")
	end,
})
