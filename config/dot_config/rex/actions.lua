local M = {}

---An action that swaps the active mode for `mode`.
---@param mode string
---@param title string
---@param once? boolean
---@return string name
function M.switch_mode(mode, title, once)
	local name = "mode_" .. mode
	rex.action({
		name = name,
		title = title,
		category = "Modes",
		run = function()
			rex.client.queue("client.mode.exit_all")
			rex.client.queue("client.mode.enter", { name = mode, once = once })
		end,
	})
	return name
end

---An action that runs a command and then returns to insert mode.
---@param action string
---@param title string
---@param args? table<string, rex.ArgType>
---@return string name
function M.exec(action, title, args)
	local name = "exec_" .. action:gsub("%.", "_")
	rex.action({
		name = name,
		title = title,
		category = "Modes",
		args = args,
		run = function(_, a)
			rex.client.queue(action, a or {})
			rex.client.queue("client.mode.exit_all")
		end,
	})
	return name
end

return M
