-- :checkhealth patagonia
local M = {}

function M.check()
	local health = vim.health
	-- report_* are the pre-0.10 names, kept so this runs on the old versions it warns about.
	local start, ok, err = health.start or health.report_start, health.ok or health.report_ok, health.error or health.report_error

	start("patagonia.nvim")

	local v = vim.version()
	local version = string.format("%d.%d.%d", v.major, v.minor, v.patch)
	if vim.fn.has("nvim-0.10") == 1 then
		ok("Neovim " .. version)
	else
		err("Neovim " .. version .. " is too old", { "Patagonia needs Neovim 0.10 or newer." })
	end

	if vim.o.termguicolors then
		ok("'termguicolors' is on")
	else
		err("'termguicolors' is off, so colours will be wrong", {
			"Use a terminal with true colour support, or add `vim.o.termguicolors = true` to your config.",
		})
	end
end

return M
