local colors = require("nutriusterm.colors")
local groups = require("nutriusterm.groups")

local M = {}

---@param opts? nutriusterm.Config
function M.setup(opts)
	opts = require("nutriusterm.config").extend(opts)

	local palette = colors.setup(opts)
	local highlights = groups.setup(palette, opts)

	if vim.g.colors_name then
		vim.cmd("hi clear")
	end

	vim.o.termguicolors = true
	vim.g.colors_name = "nutriusterm"

	-- for group, hl in pairs(highlights) do
	-- 	vim.api.nvim_set_hl(0, group, hl)
	-- end

	for group, hl in pairs(highlights) do
		if type(hl) == "table" then
			local sanitized = vim.deepcopy(hl)
			if sanitized.link then
				-- Neovim rejects extra attributes alongside `link` in nvim_set_hl
				sanitized = { link = sanitized.link }
			end
			vim.api.nvim_set_hl(0, group, sanitized)
		end
	end

	if opts.terminal_colors then
		vim.g.terminal_color_0 = palette.bg_dark
		vim.g.terminal_color_1 = palette.red
		vim.g.terminal_color_2 = palette.mint
		vim.g.terminal_color_3 = palette.amber
		vim.g.terminal_color_4 = palette.sage
		vim.g.terminal_color_5 = palette.pink
		vim.g.terminal_color_6 = palette.sage
		vim.g.terminal_color_7 = palette.fg
		vim.g.terminal_color_8 = palette.fg_gutter
		vim.g.terminal_color_9 = palette.red
		vim.g.terminal_color_10 = palette.mint
		vim.g.terminal_color_11 = palette.amber
		vim.g.terminal_color_12 = palette.sage
		vim.g.terminal_color_13 = palette.pink
		vim.g.terminal_color_14 = palette.mint
		vim.g.terminal_color_15 = palette.fg
	end

	return palette, highlights, opts
end

return M
