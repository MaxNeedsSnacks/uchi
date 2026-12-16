vim.pack.add({
	"https://github.com/MunifTanjim/nui.nvim",
	"https://github.com/folke/noice.nvim",
})

-- some servers rerun these short tasks on every keystroke
-- and it's bugging me the fuck out because it keeps spamming
-- the bottom right of my screen, can you please *not*??
-- anyways, this hides tasks started in insert mode
local noisy = {
	fsautocomplete = { "Typechecking", "Checking" },
	jdtls = { "Building", "Validate documents", "Publish Diagnostics" },
}

local function is_noise(message)
	local opts = message.opts
	if opts.from_insert == nil then
		opts.from_insert = vim.api.nvim_get_mode().mode:sub(1, 1) == "i"
	end
	if opts.from_insert then
		return true
	end

	local task = opts.progress
	for _, needle in ipairs(noisy[task.client] or {}) do
		if task.title and task.title:find(needle, 1, true) then
			return true
		end
	end
	return false
end

require("noice").setup({
	-- the command line takes over the bottom row while typing
	cmdline = {
		view = "cmdline",
		format = {
			cmdline = { pattern = "^:", icon = "", lang = "vim" },
			search_down = { kind = "search", pattern = "^/", icon = " ", lang = "regex" },
			search_up = { kind = "search", pattern = "^%?", icon = " ", lang = "regex" },
			filter = { pattern = "^:%s*!", icon = "$", lang = "fish" },
			lua = { pattern = { "^:%s*lua%s+", "^:%s*lua%s*=%s*", "^:%s*=%s*" }, icon = "", lang = "lua" },
			help = { pattern = "^:%s*he?l?p?%s+", icon = "?" },
			input = { view = "cmdline_input", icon = "󰥻 " },
		},
	},
	messages = {
		view_search = "mini",
	},
	lsp = {
		progress = { view = "mini" },
		-- render hover and signature docs through treesitter
		override = {
			["vim.lsp.util.convert_input_to_markdown_lines"] = true,
			["vim.lsp.util.stylize_markdown"] = true,
		},
	},
	presets = {
		bottom_search = true,
		long_message_to_split = true,
		lsp_doc_border = true,
	},
	views = {
		mini = { win_options = { winblend = 0 } },
	},
	routes = {
		{ filter = { event = "msg_show", kind = { "shell_out" } }, view = "split", opts = { level = "info" } },
		{ filter = { event = "msg_show", kind = { "shell_err" } }, view = "notify", opts = { level = "error" } },
		{ filter = { event = "lsp", kind = "progress", cond = is_noise }, opts = { skip = true } },
	},
})
