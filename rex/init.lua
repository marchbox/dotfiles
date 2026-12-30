-- Set these Ghostty equivalents in the Mac app, not in Lua:
-- https://www.superlogical.com/rex/docs/reference/mac-settings
--
-- Terminal > Shell: set Startup command to /opt/homebrew/bin/fish --login.
-- Terminal > Typography: select MonoLisa at 14 pt. Under Advanced Font
--   Settings, add Noto Sans SC, then Apple Color Emoji as fallbacks.
-- Terminal > Colors: enable Use Display P3 color space.
-- Terminal > Keyboard: set the left Option key to send Alt.

local prefix = "ctrl+t>"

-- Consume these shortcuts instead of passing them to the terminal.
local function ignore()
  return true
end
rex.bind("cmd+t", ignore)
rex.bind("cmd+w", ignore)

rex.bind(prefix .. "c", "client.tab.new")
rex.bind(prefix .. "x", "client.close")
rex.bind(prefix .. "o", "client.palette.toggle")
rex.bind(prefix .. "w", "client.quick_terminal.toggle")
rex.bind(prefix .. "f", "pane.zoom")
rex.bind(prefix .. "t", "client.tab.next")
rex.bind(prefix .. "shift+/", "client.key_hints.show")

for index = 1, 9 do
  rex.bind(prefix .. index, "client.tab.goto", { index = index })
end

rex.bind("ctrl+[", "client.scroll.lines", { count = -5 })
rex.bind("ctrl+]", "client.scroll.lines", { count = 5 })

rex.bind(prefix .. "s", "pane.split", { direction = "down" })
rex.bind(prefix .. "v", "pane.split", { direction = "right" })
rex.bind(prefix .. "h", "pane.focus_next")
rex.bind(prefix .. "d", "pane.focus_previous")

rex.mode("resize", { exclusive = true })
rex.bind(prefix .. "r", "client.mode.enter", { name = "resize" })
rex.bind("resize/escape", "client.mode.exit")

-- Use 5% steps in place of Ghostty's fixed 30-pixel step.
local directions = { e = "up", n = "down", m = "left", i = "right" }
for key, direction in pairs(directions) do
  rex.bind(prefix .. "ctrl+" .. key, "pane.split", { direction = direction })
  rex.bind(prefix .. key, "pane.focus", { direction = direction })
  rex.bind("resize/" .. key, "pane.resize", { direction = direction, amount = 5 })
end
