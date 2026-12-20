local config = require("nutriusterm.config")

local M = {}

---@class nutriusterm.Palette
M.palette = {
	bg = "#111111",
	bg_dark = "#0c0c0c",
	bg_highlight = "#1b161a",
	bg_visual = "#2b1626",
	fg = "#e6dfd8",
	fg_muted = "#7f8f82",
	fg_gutter = "#4f5952",
	border = "#2d242b",
	pink = "#ff4fa3",
	mint = "#7be0a6",
	sage = "#6ca88a",
	peach = "#f29b7e",
	amber = "#e5c07b",
	red = "#ff5c77",
	smoke_green = "#13221b",
	smoke_magenta = "#241120",
}

---@param opts? nutriusterm.Config
---@return nutriusterm.Palette
function M.setup(opts)
	opts = opts or config.options
	local colors = vim.deepcopy(M.palette)

	-- Subtle tinted heading surfaces derived from your existing palette
	colors.markdown_h1_bg = colors.smoke_green
	colors.markdown_h2_bg = colors.smoke_magenta
	colors.markdown_h3_bg = colors.bg_highlight
	colors.markdown_h4_bg = colors.bg_dark

	if type(opts.on_colors) == "function" then
		opts.on_colors(colors)
	end

	return colors
end

return M
