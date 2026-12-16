-- Ghostty (~/.config/ghostty/config)
rex.bind("shift+cmd+right", "client.tab.next")
rex.bind("shift+cmd+left", "client.tab.previous")
rex.bind("cmd+backspace", "pane.send_key", { key = "ctrl+u" })
rex.bind("alt+backspace", "pane.send_key", { key = "ctrl+w" })

-- all my zellij binds as one giant file
require("zellij")
