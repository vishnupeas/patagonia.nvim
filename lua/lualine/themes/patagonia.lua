-- Lualine theme for Patagonia (dawn and dusk). Picked up automatically by `theme = "auto"`.
local c = require("patagonia").colors()

local function mode(bg, fg)
	return {
		a = { fg = fg or c.bg, bg = bg, gui = "bold" },
		b = { fg = c.status_fg, bg = c.status_alt },
		c = { fg = c.status_fg, bg = c.status },
	}
end

return {
	normal = mode(c.badge, c.ink),
	insert = mode(c.violet),
	visual = mode(c.magenta),
	replace = mode(c.error),
	command = mode(c.copper),
	terminal = mode(c.blue),
	inactive = {
		a = { fg = c.grey, bg = c.grey_light, gui = "bold" },
		b = { fg = c.grey, bg = c.grey_light },
		c = { fg = c.grey, bg = c.grey_light },
	},
}
