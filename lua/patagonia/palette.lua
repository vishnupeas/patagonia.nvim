-- Patagonia colours: dawn (light) and dusk (dark), from the Patagonia Ghostty themes.
-- Every highlight group and the lualine theme read their colours from here. Users can
-- change any of them with `on_colors` in setup().

---@alias patagonia.Variant "dawn"|"dusk"

---@class patagonia.Colors
---@field name patagonia.Variant
---@field bg string editor background
---@field fg string editor foreground
---@field ink string dark text on light highlights (search, gold labels)
---@field subtle string cursor column, colour column
---@field float string floating windows
---@field border string
---@field selection string
---@field gutter string line numbers, sign column
---@field cursor_nr string current line number
---@field cursorline string
---@field pick string selected item in lists, folds
---@field badge string status bar mode label in normal mode
---@field grey string comments
---@field dim string dimmed text
---@field line_nr string
---@field grey_light string completion menu, tab line
---@field status string status bar
---@field status_alt string
---@field status_fg string
---@field copper string
---@field blue string
---@field violet string
---@field raspberry string
---@field magenta string
---@field purple string
---@field teal string
---@field error string
---@field gold string search matches
---@field lilac string added lines, tag background
---@field rose string deleted lines
---@field error_bg string
---@field diff_change string
---@field diff_text string
---@field reference string LSP "same symbol" highlight
---@field error_tint string background behind error diagnostics
---@field warn_tint string
---@field info_tint string
---@field hint_tint string
---@field terminal string[] :terminal colours 0-15
---@field keyword string syntax role (default: violet)
---@field fn string syntax role (default: purple)
---@field type string syntax role (default: teal)
---@field number string syntax role (default: copper)
---@field property string syntax role (default: blue)
---@field constant string syntax role (default: copper)
---@field string string syntax role (default: raspberry)
---@field special string syntax role (default: magenta)
---@field heading string syntax role (default: blue)
---@field accent string UI role: matches, prompts, headers (default: blue)

-- Dawn (light): Patagonia Dawn ----------------------------------------------------
local dawn = {
	name = "dawn",
	bg = "#f5f0fc", -- Patagonia Dawn background
	fg = "#2f1552", -- Patagonia Dawn foreground
	ink = "#2f1552", -- dark text on light highlights (search, gold labels)
	subtle = "#efe8fa", -- cursor column, colour column
	float = "#ede5f9", -- floating windows (Telescope, hover, which-key)
	border = "#c9bbe6",
	selection = "#d2c0f2", -- Patagonia Dawn selection

	gutter = "#fbeacf", -- pale gold: line numbers, sign column
	cursor_nr = "#2f1552", -- current line number
	cursorline = "#e4d6fc", -- saturated lavender
	pick = "#fbeacf", -- selected item in lists (Telescope, completion), folds
	badge = "#fbeacf", -- status bar mode label in normal mode

	grey = "#7a6ca6", -- comments
	dim = "#8a7cb0", -- dimmed text (Patagonia colour 8)
	line_nr = "#8a7cb0",
	grey_light = "#e6dcf7", -- completion menu, tab line

	status = "#2f1552", -- status bar: Patagonia's dark background
	status_alt = "#4b3a7a",
	status_fg = "#e5dff1",

	copper = "#cc6400", -- warnings, git changes
	blue = "#3f5bc8",
	violet = "#6a4fd0",
	raspberry = "#c23a6e",
	magenta = "#b02fa3",
	purple = "#8a2fc4", -- between violet and magenta
	teal = "#16707f", -- types and classes

	error = "#b0245a",
	gold = "#fdd194", -- search matches (Patagonia yellow)
	lilac = "#e6defa", -- tag/typedef background, added lines
	rose = "#f8d9e5", -- deleted lines
	error_bg = "#f8d9e5",
	diff_change = "#fbeacf",
	diff_text = "#f8ddaf",
	reference = "#e3e8f8", -- LSP "same symbol" highlight

	error_tint = "#fbe6ee", -- backgrounds behind diagnostic messages
	warn_tint = "#f9eae3",
	info_tint = "#e8ecfa",
	hint_tint = "#ece6fb",

	terminal = { -- :terminal colours 0-15, straight from Patagonia Dawn
		"#2f1552", "#c23a6e", "#6a4fd0", "#a8573f", "#3f5bc8", "#b02fa3", "#3a6cc0", "#6e6390",
		"#8a7cb0", "#d2528a", "#7a5fda", "#b4634e", "#7a4cd9", "#c23fb4", "#4a7ed0", "#4b3a7a",
	},
}

-- Dusk (dark): Patagonia ---------------------------------------------------------
local dusk = {
	name = "dusk",
	bg = "#2f1552", -- Patagonia background
	fg = "#e5dff1", -- Patagonia foreground
	ink = "#2f1552",
	subtle = "#381b60",
	float = "#3a1d64",
	border = "#5c4a8f",
	selection = "#62349a", -- Patagonia selection

	gutter = "#271044", -- a shade deeper than the page
	cursor_nr = "#fdd194", -- current line number in Patagonia gold
	cursorline = "#40206e",
	pick = "#4a2a78",
	badge = "#fdd194", -- Patagonia gold

	grey = "#8c7bb5", -- comments (Patagonia colour 8)
	dim = "#7a6aa6",
	line_nr = "#8c7bb5",
	grey_light = "#3f2670",

	status = "#1f0c38",
	status_alt = "#4b3a7a",
	status_fg = "#e5dff1",

	copper = "#f3b688", -- Patagonia peach: warnings, git changes
	blue = "#7cbbfd",
	violet = "#ab98f5",
	raspberry = "#f498ce",
	magenta = "#ff8af6",
	purple = "#d49bfa",
	teal = "#78ddf7", -- Patagonia cyan

	error = "#f7878f",
	gold = "#fdd194",
	lilac = "#45287a",
	rose = "#5a2350",
	error_bg = "#5a2350",
	diff_change = "#3f2c55",
	diff_text = "#5e4a2e",
	reference = "#3b2f73",

	error_tint = "#4a1a4a",
	warn_tint = "#45284a",
	info_tint = "#2c2a66",
	hint_tint = "#3a2668",

	terminal = { -- straight from Patagonia
		"#4b3a7a", "#f7878f", "#ab98f5", "#f3b688", "#6c78e2", "#ff8af6", "#78ddf7", "#c9bfe0",
		"#8c7bb5", "#fda38c", "#b6a4f7", "#fdd194", "#7cbbfd", "#f498ce", "#87e6fd", "#f3eefb",
	},
}

-- Syntax roles: the same in both, so code is coloured alike in dawn and dusk.
-- Each role takes its colour after `on_colors` runs, so recolouring `violet` also
-- recolours keywords, unless `on_colors` set the role itself.
local roles = {
	keyword = "violet", -- public, private, readonly, function, class, if, return
	fn = "purple", -- function and method names
	type = "teal", -- User, int, string, class names
	number = "copper",
	property = "blue",
	constant = "copper", -- MAX, null, true
	string = "raspberry",
	special = "magenta",
	heading = "blue",
	accent = "blue", -- UI highlights: matches, prompts, headers
}

local M = {}

--- A fresh copy of a variant's colours, changed by `on_colors`, with roles filled in.
---@param variant patagonia.Variant
---@param on_colors? fun(colors: patagonia.Colors)
---@return patagonia.Colors
function M.get(variant, on_colors)
	local p = vim.deepcopy(variant == "dusk" and dusk or dawn)
	if on_colors then
		on_colors(p)
	end
	for role, color in pairs(roles) do
		if p[role] == nil then
			p[role] = p[color]
		end
	end
	return p
end

return M
