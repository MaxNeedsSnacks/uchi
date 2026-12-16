-- Migrated from ~/.config/zellij/config.kdl (default_mode "locked").
-- Instead of a special locked mode, we treat a chord starting with ctrl+g
-- as entering "normal mode", so... basically nothing changes except just ctrl+g
-- doesn't really do much on its own unlike in zellij
local a = require("actions")

local modes = {
	pane = { title = "Pane Mode", keys = { "p", "ctrl+p" } },
	tab = { title = "Tab Mode", keys = { "t", "ctrl+t" } },
	resize = { title = "Resize Mode", keys = { "r", "ctrl+n" } },
	move = { title = "Move Mode", keys = { "h", "ctrl+h" } },
	session = { title = "Session Mode", keys = { "o", "ctrl+o" } },
}

local enter = {}
for mode, m in pairs(modes) do
	rex.mode(mode, { exclusive = true })
	enter[mode] = a.switch_mode(mode, m.title)
end
local tmux = a.switch_mode("tmux", "Tmux Prefix", true)

rex.bind("cmd+c", "pane.copy")
rex.bind("ctrl+b", tmux)

-- normal block, as ctrl+g chords
rex.bind("ctrl+g>ctrl+g", "pane.send_key", { key = "ctrl+g" })
rex.bind("ctrl+g>g", "pane.send_key", { key = "ctrl+g" })

for _, key in ipairs({ "cmd+c", "y", "alt+c" }) do
	rex.bind("ctrl+g>" .. key, "pane.copy")
end

for mode, m in pairs(modes) do
	for _, key in ipairs(m.keys) do
		rex.bind("ctrl+g>" .. key, enter[mode])
	end
end

rex.bind("ctrl+g>b", tmux)
rex.bind("ctrl+g>ctrl+b", tmux)

for _, dir in ipairs({ "left", "right", "up", "down" }) do
	rex.bind("ctrl+g>" .. dir, "pane.focus", { direction = dir })
end

rex.bind("ctrl+g>n", "pane.split.auto")
rex.bind("ctrl+g>x", "pane.close")

for mode in pairs(modes) do
	rex.bind(mode .. "/enter", "client.mode.exit_all")
	rex.bind(mode .. "/ctrl+g", "client.mode.exit_all")

	for _, key in ipairs({ "y", "alt+c", "cmd+c" }) do
		rex.bind(mode .. "/" .. key, "pane.copy")
	end

	for target, m in pairs(modes) do
		if target ~= mode then
			rex.bind(mode .. "/" .. m.keys[2], enter[target])
		end
	end

	rex.bind(mode .. "/ctrl+b", tmux)
end

local hjkl = { h = "left", j = "down", k = "up", l = "right", left = "left", down = "down", up = "up", right = "right" }

-- pane
for key, dir in pairs(hjkl) do
	rex.bind("pane/" .. key, "pane.focus", { direction = dir })
end
rex.bind("pane/p", "pane.focus_next")

local split = a.exec("pane.split", "Split Pane", { direction = "string" })
rex.bind("pane/n", split, { direction = "auto" })
rex.bind("pane/d", split, { direction = "down" })
rex.bind("pane/r", split, { direction = "right" })

rex.bind("pane/x", a.exec("pane.close", "Close Pane"))
rex.bind("pane/f", a.exec("pane.zoom", "Zoom Pane"))
rex.bind("pane/a", a.exec("pane.new_floating", "New Floating Pane"))
rex.bind("pane/c", a.exec("pane.rename", "Rename Pane"))

-- tab
for key, dir in pairs(hjkl) do
	local back = dir == "left" or dir == "up"
	rex.bind("tab/" .. key, back and "client.tab.previous" or "client.tab.next")
end

rex.bind("tab/n", a.exec("client.tab.new", "New Tab"))
rex.bind("tab/x", a.exec("client.tab.close", "Close Tab"))
rex.bind("tab/b", a.exec("pane.move_to_new_tab", "Move Pane to New Tab")) -- "break" pane
rex.bind("tab/r", a.exec("client.tab.rename", "Rename Tab"))
rex.bind("tab/u", a.exec("client.tab.mute", "Mute Tab"))

local goto_tab = a.exec("client.tab.goto", "Go to Tab", { index = "integer" })
for i = 1, 9 do
	rex.bind("tab/" .. i, goto_tab, { index = i })
end

-- resize and move
for key, dir in pairs(hjkl) do
	rex.bind("resize/" .. key, "pane.resize", { direction = dir })
	rex.bind("move/" .. key, "pane.move", { direction = dir })
end

rex.bind("session/w", a.exec("session.switch", "Change Session…"))
rex.bind("session/r", a.exec("session.rename", "Rename Session"))
rex.bind("session/left", a.exec("session.previous", "Previous Session"))
rex.bind("session/right", a.exec("session.next", "Next Session"))

-- tmux
rex.bind("tmux/enter", "client.mode.exit")
rex.bind("tmux/y", "pane.copy")
rex.bind("tmux/alt+c", "pane.copy")
rex.bind("tmux/ctrl+b", "pane.send_key", { key = "ctrl+b" })
rex.bind("tmux/shift+'", "pane.split", { direction = "down" })
rex.bind("tmux/shift+5", "pane.split", { direction = "right" })
rex.bind("tmux/z", "pane.zoom")
rex.bind("tmux/c", "client.tab.new")
rex.bind("tmux/,", "client.tab.rename")
rex.bind("tmux/p", "client.tab.previous")
rex.bind("tmux/n", "client.tab.next")
for key, dir in pairs(hjkl) do
	rex.bind("tmux/" .. key, "pane.focus", { direction = dir })
end
rex.bind("tmux/o", "pane.focus_next")
rex.bind("tmux/x", "pane.close")
