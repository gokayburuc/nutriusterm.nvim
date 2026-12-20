local config = require("nutriusterm.config")

local M = {}

---@param colors nutriusterm.Palette
---@param opts? nutriusterm.Config
---@return table<string, table>
function M.get(colors, opts)
	opts = opts or config.options
	local md_cfg = (opts and opts.markdown) or {}
	if md_cfg.enabled == false then
		return {}
	end

	local overrides = md_cfg.headings or {}
	local transparent = opts and opts.transparent

	local defaults = {
		[1] = { fg = colors.mint, bg = transparent and "NONE" or (colors.markdown_h1_bg or colors.bg_highlight), bold = true },
		[2] = { fg = colors.sage, bg = transparent and "NONE" or (colors.markdown_h2_bg or colors.bg_dark), bold = true },
		[3] = { fg = colors.pink, bg = transparent and "NONE" or (colors.markdown_h3_bg or colors.bg_highlight), bold = true },
		[4] = { fg = colors.amber, bg = transparent and "NONE" or (colors.markdown_h4_bg or colors.bg_dark), bold = true },
		[5] = { fg = colors.peach, italic = true },
		[6] = { fg = colors.fg_muted, italic = true },
	}

	local highlights = {}

	for level = 1, 6 do
		local base = vim.tbl_deep_extend("force", {}, defaults[level] or {}, overrides[level] or {})
		local fg = base.fg
		local bg = base.bg

		local heading_hl = {
			fg = fg,
			bg = bg,
			bold = base.bold,
			italic = base.italic,
			underline = base.underline,
		}

		highlights[("@markup.heading.%d.markdown"):format(level)] = heading_hl
		highlights[("@markup.heading.%d"):format(level)] =
			{ link = ("@markup.heading.%d.markdown"):format(level) }

		highlights[("markdownH%d"):format(level)] =
			{ link = ("@markup.heading.%d.markdown"):format(level) }
		highlights[("htmlH%d"):format(level)] =
			{ link = ("@markup.heading.%d.markdown"):format(level) }

		local integrations = md_cfg.integrations or {}
		if integrations.render_markdown ~= false then
			highlights[("RenderMarkdownH%dFg"):format(level)] = {
				fg = fg,
				bold = base.bold,
				italic = base.italic,
				underline = base.underline,
			}
			if bg then
				highlights[("RenderMarkdownH%dBg"):format(level)] = { bg = bg }
			end
		end
	end

	if md_cfg.conceal_markers ~= false then
		for level = 1, 6 do
			highlights[("@markup.heading.%d.marker.markdown"):format(level)] =
				{ link = ("@markup.heading.%d.markdown"):format(level) }
		end
	end

	highlights["@markup.strong.markdown"] = { fg = colors.fg, bold = true }
	highlights["@markup.italic.markdown"] = { fg = colors.fg, italic = true }
	highlights["@markup.strikethrough.markdown"] = { fg = colors.fg_muted, strikethrough = true }
	highlights["@markup.link.markdown"] = { fg = colors.sage, underline = true }
	highlights["@markup.link.label.markdown"] = { fg = colors.mint }
	highlights["@markup.link.url.markdown"] = { fg = colors.sage, underline = true }
	highlights["@markup.raw.markdown_inline"] = {
		fg = colors.peach,
		bg = transparent and "NONE" or colors.bg_dark,
	}
	highlights["@markup.raw.block.markdown"] = {
		fg = colors.fg,
		bg = transparent and "NONE" or colors.bg_dark,
	}
	highlights["@markup.quote.markdown"] = { fg = colors.fg_muted, italic = true }
	highlights["@markup.list.markdown"] = { fg = colors.pink }
	highlights["@markup.list.checked.markdown"] = { fg = colors.mint }
	highlights["@markup.list.unchecked.markdown"] = { fg = colors.fg_muted }
	highlights["@markup.strong"] = { link = "@markup.strong.markdown" }
	highlights["@markup.italic"] = { link = "@markup.italic.markdown" }
	highlights["@markup.strikethrough"] = { link = "@markup.strikethrough.markdown" }
	highlights["@markup.link"] = { link = "@markup.link.markdown" }
	highlights["@markup.link.label"] = { link = "@markup.link.label.markdown" }
	highlights["@markup.link.url"] = { link = "@markup.link.url.markdown" }
	highlights["@markup.quote"] = { link = "@markup.quote.markdown" }
	highlights["@markup.list"] = { link = "@markup.list.markdown" }
	highlights["@markup.raw"] = { link = "@markup.raw.markdown_inline" }

	highlights.markdownBold = { link = "@markup.strong.markdown" }
	highlights.markdownItalic = { link = "@markup.italic.markdown" }
	highlights.markdownLinkText = { link = "@markup.link.label.markdown" }
	highlights.markdownUrl = { link = "@markup.link.url.markdown" }
	highlights.markdownLink = { link = "@markup.link.markdown" }
	highlights.markdownCode = { link = "@markup.raw.markdown_inline" }
	highlights.markdownCodeBlock = { link = "@markup.raw.block.markdown" }
	highlights.markdownBlockquote = { link = "@markup.quote.markdown" }
	highlights.markdownListMarker = { link = "@markup.list.markdown" }
	highlights.markdownRule = { fg = colors.border }

	local integrations = md_cfg.integrations or {}
	if integrations.render_markdown ~= false then
		highlights.RenderMarkdownCode = { bg = colors.bg_dark }
		highlights.RenderMarkdownCodeInline = { fg = colors.peach, bg = colors.bg_dark }
		highlights.RenderMarkdownBullet = { fg = colors.pink }
		highlights.RenderMarkdownDash = { fg = colors.border }
		highlights.RenderMarkdownQuote = { fg = colors.fg_muted, italic = true }
		highlights.RenderMarkdownLink = { fg = colors.sage, underline = true }
	end

	return highlights
end

return M
