-- Window management shortcuts. Modifier: ctrl + alt (+ cmd for secondary layouts).
local hyper = { "ctrl", "alt" }
local hyperCmd = { "ctrl", "alt", "cmd" }

hs.window.animationDuration = 0

-- Move focused window to a unit rect (x, y, w, h as fractions of the screen).
local function place(x, y, w, h)
  return function()
    local win = hs.window.focusedWindow()
    if not win then return end
    local f = win:screen():frame()
    win:setFrame({
      x = f.x + f.w * x,
      y = f.y + f.h * y,
      w = f.w * w,
      h = f.h * h,
    })
  end
end

local layouts = {
  -- halves
  { hyper, "left",  0,   0,   0.5, 1 },
  { hyper, "right", 0.5, 0,   0.5, 1 },
  { hyper, "up",    0,   0,   1,   0.5 },
  { hyper, "down",  0,   0.5, 1,   0.5 },
  -- quarters
  { hyper, "U", 0,   0,   0.5, 0.5 },
  { hyper, "I", 0.5, 0,   0.5, 0.5 },
  { hyper, "J", 0,   0.5, 0.5, 0.5 },
  { hyper, "K", 0.5, 0.5, 0.5, 0.5 },
  -- thirds
  { hyper, "D", 0,       0, 1 / 3, 1 },
  { hyper, "F", 1 / 3,   0, 1 / 3, 1 },
  { hyper, "G", 2 / 3,   0, 1 / 3, 1 },
  -- two thirds
  { hyper, "E", 0,     0, 2 / 3, 1 },
  { hyper, "T", 1 / 3, 0, 2 / 3, 1 },
  -- maximize / center
  { hyper, "return", 0,    0,   1,   1 },
  { hyper, "C",      0.15, 0.1, 0.7, 0.8 },
}

for _, l in ipairs(layouts) do
  hs.hotkey.bind(l[1], l[2], place(l[3], l[4], l[5], l[6]))
end

-- Move window to next/previous display, keeping its relative layout.
hs.hotkey.bind(hyperCmd, "right", function()
  local win = hs.window.focusedWindow()
  if win then win:moveToScreen(win:screen():next(), true, true) end
end)
hs.hotkey.bind(hyperCmd, "left", function()
  local win = hs.window.focusedWindow()
  if win then win:moveToScreen(win:screen():previous(), true, true) end
end)

-- Reload config.
hs.hotkey.bind(hyperCmd, "R", hs.reload)
hs.alert.show("Hammerspoon config loaded")
