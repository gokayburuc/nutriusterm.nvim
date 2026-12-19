local M = {}

---@param colors nutriusterm.Palette
---@param opts nutriusterm.Config
function M.setup(colors, opts)
	opts = opts or require("nutriusterm.config").options
	local groups = {
		Normal = { fg = colors.fg, bg = opts.transparent and "NONE" or colors.bg },
		NormalFloat = { fg = colors.fg, bg = opts.styles.floats == "transparent" and "NONE" or colors.bg_dark },
		FloatBorder = { fg = colors.pink, bg = opts.styles.floats == "transparent" and "NONE" or colors.bg_dark },
		CursorLine = { bg = colors.bg_highlight },
		CursorLineNr = { fg = colors.pink, bold = true },
		LineNr = { fg = colors.fg_gutter },
		Visual = { bg = colors.bg_visual },
		Search = { fg = colors.bg, bg = colors.amber },
		IncSearch = { fg = colors.bg, bg = colors.pink },
		StatusLine = { fg = colors.fg, bg = colors.bg_dark },
		StatusLineNC = { fg = colors.fg_muted, bg = colors.bg_dark },
		TabLineSel = { fg = colors.bg, bg = colors.pink, bold = true },
		VertSplit = { fg = colors.border },
		WinSeparator = { fg = colors.border },
		Pmenu = { fg = colors.fg, bg = colors.bg_dark },
		PmenuSel = { fg = colors.bg, bg = colors.mint, bold = true },

		-- Syntax & Treesitter
		Comment = vim.tbl_extend("force", { fg = colors.fg_muted }, opts.styles.comments or {}),
		Constant = { fg = colors.peach },
		String = { fg = colors.mint },
		Number = { fg = colors.peach },
		Boolean = { fg = colors.pink },
		Function = vim.tbl_extend("force", { fg = colors.sage }, opts.styles.functions or {}),
		Keyword = vim.tbl_extend("force", { fg = colors.pink }, opts.styles.keywords or {}),
		Statement = { fg = colors.pink },
		Type = { fg = colors.mint },
		Identifier = vim.tbl_extend("force", { fg = colors.fg }, opts.styles.variables or {}),
		Operator = { fg = colors.fg_muted },
		["@variable"] = vim.tbl_extend("force", { fg = colors.fg }, opts.styles.variables or {}),
		["@function.call"] = { fg = colors.mint },
		["@keyword.return"] = { fg = colors.pink, bold = true },

		-- Diagnostics
		DiagnosticError = { fg = colors.red },
		DiagnosticWarn = { fg = colors.amber },
		DiagnosticInfo = { fg = colors.mint },
		DiagnosticHint = { fg = colors.sage },

		-- Sidebars
		NvimTreeNormal = { fg = colors.fg, bg = opts.styles.sidebars == "transparent" and "NONE" or colors.bg_dark },
		NvimTreeFolderName = { fg = colors.sage },
		NvimTreeOpenedFolderName = { fg = colors.mint, bold = true },
		NvimTreeRootFolder = { fg = colors.pink, bold = true },
	}

	if type(opts.on_highlights) == "function" then
		opts.on_highlights(groups, colors)
	end

	return groups
end

return M
