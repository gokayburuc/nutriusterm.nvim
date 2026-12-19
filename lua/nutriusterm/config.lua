local M = {}

---@class nutriusterm.Config
local defaults = {
	style = "nutriusterm",
	transparent = false,
	terminal_colors = true,
	styles = {
		comments = { italic = true },
		keywords = { italic = true },
		functions = {},
		variables = {},
		sidebars = "dark",
		floats = "dark",
	},
	sidebars = { "qf", "vista_kind", "terminal", "packer", "nvim-tree", "neo-tree" },
	---@type fun(colors: nutriusterm.Palette)
	on_colors = function(colors) end,
	---@type fun(highlights: table, colors: nutriusterm.Palette)
	on_highlights = function(highlights, colors) end,
}

---@type nutriusterm.Config
M.options = {}

function M.setup(options)
	M.options = vim.tbl_deep_extend("force", {}, defaults, options or {})
end

function M.extend(options)
	M.options = vim.tbl_deep_extend("force", {}, M.options or defaults, options or {})
	return M.options
end

M.setup()

return M
