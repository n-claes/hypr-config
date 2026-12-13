hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60", position = "0x0", scale = 1 })
hl.monitor({ output = "DP-1", mode = "3840x2160@59.997", position = "1920x0", scale = 1.2 })

-- Anything else: preferred mode placed right side
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

hl.animation({ leaf = "borderangle", enabled = true, speed = 100, bezier = "liner", style = "loop" })
