-- Patagonia for Neovim: dawn (light) and dusk (dark).
-- Structure built on silent.vim by Pascal Vasilii; colours from the Patagonia Ghostty themes.
local M = {}

---@class patagonia.Config
---@field transparent? boolean no editor background, so the terminal's background shows through
---@field terminal_colors? boolean set the 16 :terminal colours
---@field on_colors? fun(colors: table) change colours before highlights are built
---@field on_highlights? fun(highlights: table, colors: table) change highlight groups before they're applied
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

--- The variant that is (or would be) in use: an explicit one from
--- `:colorscheme patagonia-dawn` / `patagonia-dusk`, otherwise it follows 'background'.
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
---@param variant? "dawn"|"dusk"
function M.colors(variant)
	local c = require("patagonia.palette").get(variant or current_variant())
	c.transparent = M.config.transparent
	if M.config.on_colors then
		M.config.on_colors(c)
	end
	return c
end

--- Apply the colorscheme.
---@param variant? "dawn"|"dusk" fixed variant; nil follows 'background'
function M.load(variant)
	local name = variant and ("patagonia-" .. variant) or "patagonia"
	-- Checked before `highlight clear`, which also clears g:colors_name.
	local reloading = vim.g.colors_name == name

	vim.cmd("highlight clear")
	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end

	-- Choosing a fixed variant sets 'background' to match. When 'background' changes
	-- later, Neovim reloads the current colorscheme; setting 'background' back during
	-- that reload makes Neovim unload the colorscheme, so a reload keeps the variant's
	-- colours and leaves 'background' alone.
	vim.g.colors_name = nil -- so setting 'background' here doesn't trigger a reload mid-load
	if variant and not reloading then
		local bg = variant == "dusk" and "dark" or "light"
		if vim.o.background ~= bg then
			vim.o.background = bg
		end
	end
	vim.g.colors_name = name

	local c = M.colors(variant)
	local highlights = require("patagonia.highlights")
	local groups = highlights.highlights(c)
	if M.config.on_highlights then
		M.config.on_highlights(groups, c)
	end
	for group, spec in pairs(groups) do
		vim.api.nvim_set_hl(0, group, spec)
	end
	if M.config.terminal_colors then
		highlights.terminal(c)
	end
end

return M
