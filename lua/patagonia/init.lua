-- Patagonia for Neovim: dawn (light) and dusk (dark).
-- Structure built on silent.vim by Pascal Vasilii; colours from the Patagonia Ghostty themes.
local M = {}

---@class patagonia.Config
---@field transparent? boolean no editor background, so the terminal's background shows through
---@field terminal_colors? boolean set the 16 :terminal colours
---@field on_colors? fun(colors: patagonia.Colors) change colours before highlights are built
---@field on_highlights? fun(highlights: patagonia.Highlights, colors: patagonia.Colors) change highlight groups before they're applied
local defaults = {
	transparent = false,
	terminal_colors = true,
	on_colors = nil,
	on_highlights = nil,
}

---@type patagonia.Config
M.config = vim.deepcopy(defaults)

---@param opts? patagonia.Config
function M.setup(opts)
	M.config = vim.tbl_deep_extend("force", vim.deepcopy(defaults), opts or {})
end

--- Raise an error, blamed on the caller of the public function, unless `variant`
--- is nil, "dawn" or "dusk".
---@param variant any
local function check_variant(variant)
	if variant ~= nil and variant ~= "dawn" and variant ~= "dusk" then
		error(('patagonia: unknown variant %s (expected "dawn" or "dusk")'):format(vim.inspect(variant)), 3)
	end
end

--- The variant that is (or would be) in use: an explicit one from
--- `:colorscheme patagonia-dawn` / `patagonia-dusk`, otherwise it follows 'background'.
---@return patagonia.Variant
local function current_variant()
	local name = vim.g.colors_name
	if name == "patagonia-dawn" then
		return "dawn"
	elseif name == "patagonia-dusk" then
		return "dusk"
	end
	return vim.o.background == "dark" and "dusk" or "dawn"
end

--- Colours for a variant (default: the one in use), after `on_colors`.
---@param variant? patagonia.Variant
---@return patagonia.Colors
function M.colors(variant)
	check_variant(variant)
	return require("patagonia.palette").get(variant or current_variant(), M.config.on_colors)
end

--- Apply the colorscheme.
---@param variant? patagonia.Variant fixed variant; nil follows 'background'
function M.load(variant)
	check_variant(variant)

	local name = variant and ("patagonia-" .. variant) or "patagonia"
	local reloading = vim.g.colors_name == name

	-- Also clears g:colors_name, so setting 'background' below doesn't reload us mid-load.
	vim.cmd("highlight clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end

	-- Choosing a fixed variant sets 'background' to match. When 'background' changes
	-- later, Neovim reloads the current colorscheme; setting 'background' back during
	-- that reload makes Neovim unload the colorscheme, so a reload keeps the variant's
	-- colours and leaves 'background' alone.
	if variant and not reloading then
		local bg = variant == "dusk" and "dark" or "light"
		if vim.o.background ~= bg then
			vim.o.background = bg
		end
	end
	vim.g.colors_name = name

	local c = M.colors(variant)
	local groups = require("patagonia.highlights")(c, M.config)
	if M.config.on_highlights then
		M.config.on_highlights(groups, c)
	end
	for group, spec in pairs(groups) do
		vim.api.nvim_set_hl(0, group, spec)
	end
	if M.config.terminal_colors then
		for i, color in ipairs(c.terminal) do
			vim.g["terminal_color_" .. (i - 1)] = color
		end
	end
end

return M
