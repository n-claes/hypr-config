local mainMod  = "SUPER"
local terminal = "foot"
local files    = "nautilus"
local browser  = "google-chrome"
local browser2 = "microsoft-edge"
local editor   = "code"
local menu     = "fuzzel"
local scripts  = "~/.config/hypr/scripts"

local function key(mods, k)
    if mods == "" then return k end
    return mods .. " + " .. k
end
local M = mainMod

-- Apps
hl.bind(key(M, "T"), hl.dsp.exec_cmd(terminal))
hl.bind(key(M, "F"), hl.dsp.exec_cmd(files))
hl.bind(key(M, "Z"), hl.dsp.exec_cmd(browser))
hl.bind(key(M, "C"), hl.dsp.exec_cmd(browser2))
hl.bind(key(M, "X"), hl.dsp.exec_cmd(editor))
hl.bind("ALT + SPACE", hl.dsp.exec_cmd("pkill -x fuzzel || " .. menu))

-- Session
hl.bind(key(M, "Q"),           hl.dsp.window.close())
hl.bind(key(M, "SHIFT + Q"),   hl.dsp.window.kill())
hl.bind(key(M, "SHIFT + F"),   hl.dsp.window.float({ action = "toggle" }))
hl.bind("CTRL + ALT + Q",      hl.dsp.exit())
hl.bind("CTRL + ALT + L",      hl.dsp.exec_cmd("loginctl lock-session"))
hl.bind("CTRL + ALT + P",      hl.dsp.exec_cmd(scripts .. "/powermenu.sh"))
hl.bind(key(M, "CTRL + V"),    hl.dsp.exec_cmd(scripts .. "/clipboard.sh"))
hl.bind(key(M, "B"),           hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))       -- hide/show bar
hl.bind(key(M, "R"),           hl.dsp.exec_cmd(scripts .. "/reload-ui.sh"))    -- restart waybar + swaync
hl.bind(key(M, "M"),           hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

-- Master layout
hl.bind(key(M, "I"),            hl.dsp.layout("addmaster"))
hl.bind(key(M, "CTRL + D"),     hl.dsp.layout("removemaster"))
hl.bind(key(M, "J"),            hl.dsp.layout("cyclenext"))
hl.bind(key(M, "K"),            hl.dsp.layout("cycleprev"))
hl.bind(key(M, "CTRL + Return"),hl.dsp.layout("swapwithmaster"))

-- Focus / move / resize
for _, d in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(key(M, d),          hl.dsp.focus({ direction = d }))
    hl.bind(key(M, "CTRL + " .. d), hl.dsp.window.move({ direction = d }))
end

hl.bind(key(M, "SHIFT + left"),  hl.dsp.window.resize({ x = -50, y = 0,   relative = true }), { repeating = true })
hl.bind(key(M, "SHIFT + right"), hl.dsp.window.resize({ x = 50,  y = 0,   relative = true }), { repeating = true })
hl.bind(key(M, "SHIFT + up"),    hl.dsp.window.resize({ x = 0,   y = -50, relative = true }), { repeating = true })
hl.bind(key(M, "SHIFT + down"),  hl.dsp.window.resize({ x = 0,   y = 50,  relative = true }), { repeating = true })

hl.bind(key(M, "mouse:272"), hl.dsp.window.drag(),   { mouse = true })
hl.bind(key(M, "mouse:273"), hl.dsp.window.resize(), { mouse = true })

-- Workspaces
for i = 1, 10 do
    local code = "code:" .. (i + 9)
    hl.bind(key(M, code),            hl.dsp.focus({ workspace = i }))
    hl.bind(key(M, "SHIFT + " .. code), hl.dsp.window.move({ workspace = i, follow = true }))
    hl.bind(key(M, "CTRL + " .. code),  hl.dsp.window.move({ workspace = i, follow = false }))
end

hl.bind(key(M, "SHIFT + bracketleft"),  hl.dsp.window.move({ workspace = "-1", follow = true }))
hl.bind(key(M, "SHIFT + bracketright"), hl.dsp.window.move({ workspace = "+1", follow = true }))
hl.bind(key(M, "CTRL + bracketleft"),   hl.dsp.window.move({ workspace = "-1", follow = false }))
hl.bind(key(M, "CTRL + bracketright"),  hl.dsp.window.move({ workspace = "+1", follow = false }))

hl.bind(key(M, "Tab"),         hl.dsp.focus({ workspace = "m+1" }))
hl.bind(key(M, "SHIFT + Tab"), hl.dsp.focus({ workspace = "m-1" }))
hl.bind(key(M, "period"),      hl.dsp.focus({ workspace = "e+1" }))
hl.bind(key(M, "comma"),       hl.dsp.focus({ workspace = "e-1" }))
hl.bind(key(M, "mouse_down"),  hl.dsp.focus({ workspace = "e+1" }))
hl.bind(key(M, "mouse_up"),    hl.dsp.focus({ workspace = "e-1" }))

-- Media / volume / brightness
local osd = scripts .. "/osd.sh "
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd(osd .. "volume-up"),       { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd(osd .. "volume-down"),     { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd(osd .. "volume-mute"),     { locked = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd(osd .. "mic-mute"),        { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(osd .. "brightness-up"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(osd .. "brightness-down"), { locked = true, repeating = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
hl.bind("XF86AudioStop",  hl.dsp.exec_cmd("playerctl stop"),       { locked = true })

-- Screenshots
hl.bind("Print",         hl.dsp.exec_cmd(scripts .. "/screenshot.sh area"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd(scripts .. "/screenshot.sh screen"))
hl.bind("ALT + Print",   hl.dsp.exec_cmd(scripts .. "/screenshot.sh window"))
