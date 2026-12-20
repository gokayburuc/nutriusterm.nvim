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
		PreProc = { fg = colors.pink },
		Special = { fg = colors.peach },
		SpecialChar = { fg = colors.peach },
		Delimiter = { fg = colors.fg_muted },
		Todo = { fg = colors.bg, bg = colors.amber, bold = true },
		Underlined = { underline = true },

		-- Neovim Treesitter
		["@variable"] = vim.tbl_extend("force", { fg = colors.fg }, opts.styles.variables or {}),
		["@variable.builtin"] = vim.tbl_extend("force", { fg = colors.peach }, opts.styles.variables or {}),
		["@variable.parameter"] = vim.tbl_extend("force", { fg = colors.peach }, opts.styles.variables or {}),
		["@variable.member"] = vim.tbl_extend("force", { fg = colors.fg }, opts.styles.variables or {}),
		["@constant"] = { fg = colors.peach },
		["@constant.builtin"] = { fg = colors.pink },
		["@constant.macro"] = { fg = colors.pink },
		["@module"] = { fg = colors.sage },
		["@label"] = { fg = colors.mint },
		["@string"] = { fg = colors.mint },
		["@string.documentation"] = { fg = colors.fg_muted, italic = true },
		["@string.regex"] = { fg = colors.peach },
		["@string.escape"] = { fg = colors.pink },
		["@character"] = { fg = colors.mint },
		["@character.special"] = { fg = colors.peach },
		["@boolean"] = { fg = colors.pink },
		["@number"] = { fg = colors.peach },
		["@number.float"] = { fg = colors.peach },
		["@function.call"] = { fg = colors.mint },
		["@function"] = vim.tbl_extend("force", { fg = colors.sage }, opts.styles.functions or {}),
		["@function.builtin"] = { fg = colors.sage },
		["@function.macro"] = { fg = colors.pink },
		["@method"] = { fg = colors.sage },
		["@constructor"] = { fg = colors.mint },
		["@keyword"] = vim.tbl_extend("force", { fg = colors.pink }, opts.styles.keywords or {}),
		["@keyword.function"] = vim.tbl_extend("force", { fg = colors.pink }, opts.styles.keywords or {}),
		["@keyword.return"] = { fg = colors.pink, bold = true },
		["@keyword.operator"] = { fg = colors.pink },
		["@keyword.import"] = { fg = colors.pink },
		["@keyword.conditional"] = { fg = colors.pink },
		["@keyword.repeat"] = { fg = colors.pink },
		["@keyword.exception"] = { fg = colors.pink },
		["@operator"] = { fg = colors.fg_muted },
		["@type"] = { fg = colors.mint },
		["@type.builtin"] = { fg = colors.mint },
		["@type.qualifier"] = { fg = colors.pink },
		["@type.definition"] = { fg = colors.mint },
		["@attribute"] = { fg = colors.peach },
		["@property"] = { fg = colors.fg },
		["@punctuation.delimiter"] = { fg = colors.fg_muted },
		["@punctuation.bracket"] = { fg = colors.fg_muted },
		["@punctuation.special"] = { fg = colors.peach },
		["@tag"] = { fg = colors.pink },
		["@tag.attribute"] = { fg = colors.sage },
		["@tag.delimiter"] = { fg = colors.fg_muted },
		["@comment"] = vim.tbl_extend("force", { fg = colors.fg_muted }, opts.styles.comments or {}),

		-- Diff
		diffAdded = { fg = colors.mint },
		diffRemoved = { fg = colors.red },
		diffChanged = { fg = colors.amber },
		DiffAdd = { bg = colors.smoke_green or colors.bg_dark },
		DiffChange = { bg = colors.bg_highlight },
		DiffDelete = { fg = colors.red, bg = colors.bg_dark },
		DiffText = { fg = colors.amber, bg = colors.bg_visual, bold = true },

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

		-- Telescope
		TelescopeNormal = { fg = colors.fg, bg = opts.transparent and "NONE" or colors.bg_dark },
		TelescopeBorder = { fg = colors.border, bg = opts.transparent and "NONE" or colors.bg_dark },
		TelescopePromptNormal = { fg = colors.fg, bg = opts.transparent and "NONE" or colors.bg_dark },
		TelescopePromptBorder = { fg = colors.pink, bg = opts.transparent and "NONE" or colors.bg_dark },
		TelescopePromptTitle = { fg = colors.bg, bg = colors.pink, bold = true },
		TelescopePromptPrefix = { fg = colors.pink, bold = true },
		TelescopePromptCounter = { fg = colors.fg_muted },
		TelescopePreviewNormal = { fg = colors.fg, bg = opts.transparent and "NONE" or colors.bg },
		TelescopePreviewBorder = { fg = colors.border, bg = opts.transparent and "NONE" or colors.bg },
		TelescopePreviewTitle = { fg = colors.bg, bg = colors.mint, bold = true },
		TelescopeResultsNormal = { fg = colors.fg, bg = opts.transparent and "NONE" or colors.bg_dark },
		TelescopeResultsBorder = { fg = colors.border, bg = opts.transparent and "NONE" or colors.bg_dark },
		TelescopeResultsTitle = { fg = colors.bg, bg = colors.sage, bold = true },
		TelescopeSelection = { fg = colors.fg, bg = colors.bg_visual, bold = true },
		TelescopeSelectionCaret = { fg = colors.pink, bg = colors.bg_visual, bold = true },
		TelescopeMultiSelection = { fg = colors.mint, bg = colors.bg_visual },
		TelescopeMatching = { fg = colors.amber, bold = true },

		-- Snacks.nvim
		SnacksNormal = { fg = colors.fg, bg = opts.transparent and "NONE" or colors.bg_dark },
		SnacksNormalNC = { fg = colors.fg_muted, bg = opts.transparent and "NONE" or colors.bg_dark },
		SnacksBorder = { fg = colors.border, bg = opts.transparent and "NONE" or colors.bg_dark },
		SnacksTitle = { fg = colors.bg, bg = colors.pink, bold = true },
		SnacksFooter = { fg = colors.fg_muted, bg = opts.transparent and "NONE" or colors.bg_dark },
		SnacksBackdrop = { fg = colors.bg, bg = colors.bg },
		SnacksInput = { fg = colors.fg, bg = opts.transparent and "NONE" or colors.bg_dark },
		SnacksInputBorder = { fg = colors.pink, bg = opts.transparent and "NONE" or colors.bg_dark },
		SnacksInputTitle = { fg = colors.bg, bg = colors.pink, bold = true },
		SnacksPickerNormal = { fg = colors.fg, bg = opts.transparent and "NONE" or colors.bg_dark },
		SnacksPickerBorder = { fg = colors.border, bg = opts.transparent and "NONE" or colors.bg_dark },
		SnacksPickerTitle = { fg = colors.bg, bg = colors.sage, bold = true },
		SnacksPickerPreview = { fg = colors.fg, bg = opts.transparent and "NONE" or colors.bg },
		SnacksPickerPreviewBorder = { fg = colors.border, bg = opts.transparent and "NONE" or colors.bg },
		SnacksPickerPreviewTitle = { fg = colors.bg, bg = colors.mint, bold = true },
		SnacksPickerList = { fg = colors.fg, bg = opts.transparent and "NONE" or colors.bg_dark },
		SnacksPickerSelection = { fg = colors.fg, bg = colors.bg_visual, bold = true },
		SnacksPickerSelected = { link = "SnacksPickerSelection" },
		SnacksPickerMatch = { fg = colors.amber, bold = true },
		SnacksPickerPrompt = { fg = colors.pink, bold = true },
		SnacksPickerDir = { fg = colors.sage },
		SnacksPickerFile = { fg = colors.fg },
		SnacksPickerIcon = { fg = colors.peach },
		SnacksNotifierBorder = { fg = colors.border },
		SnacksNotifierInfo = { fg = colors.mint },
		SnacksNotifierWarn = { fg = colors.amber },
		SnacksNotifierError = { fg = colors.red },
		SnacksNotifierTitle = { fg = colors.pink, bold = true },
		SnacksNotifierFooter = { fg = colors.fg_muted },
	}

	local integrations = opts.integrations or {}
	if integrations.telescope == false then
		for group in pairs(groups) do
			if group:match("^Telescope") then
				groups[group] = nil
			end
		end
	end
	if integrations.snacks == false then
		for group in pairs(groups) do
			if group:match("^Snacks") then
				groups[group] = nil
			end
		end
	end

	-- Merge Markdown heading (H1..H6) and optional render-markdown groups
	local md_cfg = opts.markdown or {}
	if md_cfg.enabled ~= false then
		local ok, markdown = pcall(require, "nutriusterm.groups.markdown")
		if ok and type(markdown.get) == "function" then
			local md_groups = markdown.get(colors, opts)
			groups = vim.tbl_extend("force", groups, md_groups)
		end
	end

	if type(opts.on_highlights) == "function" then
		opts.on_highlights(groups, colors)
	end

	return groups
end

return M
