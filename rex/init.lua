-- Prefix: ctrl+a (press ctrl+a twice to send literal ctrl+a to the terminal)
-- Docs: https://www.superlogical.com/rex/docs/customize/keyboard-shortcuts

-- Send literal ctrl+a to the terminal (mirrors: bind-key C-a send-prefix)
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Reload config (mirrors: bind r source-file ~/.tmux.conf)
rex.bind("ctrl+a>r", "client.config.reload")

-- Tabs (windows)
rex.bind("ctrl+a>c", "client.tab.new")       -- mirrors: bind c new-window
rex.bind("ctrl+a>n", "client.tab.next")      -- next tab
rex.bind("ctrl+a>p", "client.tab.previous")  -- previous tab
for i = 1, 9 do
    rex.bind("ctrl+a>" .. i, "client.tab.goto", { index = i })
end

-- Pane splitting (mirrors: bind v split-window -h, bind b split-window -v)
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>b", "pane.split", { direction = "down" })

-- Pane focus with hjkl (mirrors: bind h/j/k/l select-pane -L/-D/-U/-R)
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })

-- Pane resizing with hjkl (replaces tmux M-Arrow resize-pane 5)
rex.bind("ctrl+a>shift+h", "pane.resize", { direction = "left", amount = 5 })
rex.bind("ctrl+a>shift+j", "pane.resize", { direction = "down", amount = 5 })
rex.bind("ctrl+a>shift+k", "pane.resize", { direction = "up", amount = 5 })
rex.bind("ctrl+a>shift+l", "pane.resize", { direction = "right", amount = 5 })

-- Pane management
rex.bind("ctrl+a>z", "pane.zoom")            -- toggle pane zoom
rex.bind("ctrl+a>x", "pane.close")           -- close focused pane
rex.bind("ctrl+a>=", "pane.balance")         -- balance split sizes

-- Copy mode (tmux default: prefix [)
rex.bind("ctrl+a>[", "pane.copy_mode.enter")

-- Send Escape on ctrl+[ so apps using Kitty keyboard protocol treat it as Esc
rex.bind("ctrl+[", "pane.send_key", { key = "escape" })
