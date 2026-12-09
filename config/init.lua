-- Rex key bindings, migrated from ~/.tmux.conf (prefix ctrl+b).

-- ctrl+b starts sequences; ctrl+b twice sends ctrl+b to the program.
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- Splits and tabs
rex.bind("ctrl+b>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })
rex.bind("ctrl+b>c", "client.tab.new")

-- Pane focus
rex.bind("ctrl+b>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>l", "pane.focus", { direction = "right" })

-- Pane resize
rex.bind("ctrl+b>left", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+b>right", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+b>down", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+b>up", "pane.resize", { amount = 5, direction = "up" })

-- Repeat mode (tmux bind -r): ctrl+b then ctrl+r enters, enter or escape leaves.
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/left", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/right", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/down", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/up", "pane.resize", { amount = 5, direction = "up" })

-- Reload config
rex.bind("ctrl+b>r", "client.config.reload")
