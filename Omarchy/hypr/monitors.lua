-- Match external monitors by description, not connector name.
-- DisplayLink (evdi) assigns DVI-I-N names in arbitrary order each boot,
-- so connector-name rules end up on the wrong screen after reboot.
-- NOTE: nwg-displays rewrites this file with connector names — re-apply desc: after using it.

hl.monitor({ output = "eDP-1", mode = "1920x1080@60.02", position = "6400x1390", scale = 1.0, vrr = 0 })

-- 4K Insignia TV (middle)
hl.monitor({ output = "desc:BBY INSIGNIA-TV 0x00000001", mode = "3840x2160@59.96", position = "2560x0", scale = 1, vrr = 0 })

-- LG QHD (left)
hl.monitor({ output = "desc:LG Electronics LG HDR QHD 006NTUWFB342", mode = "2560x1440@75", position = "0x0", scale = 1, bitdepth = 10, vrr = 0 })
