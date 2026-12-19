local config = require("nutriusterm.config")
local theme = require("nutriusterm.theme")

local M = {}

---@param opts? nutriusterm.Config
function M.load(opts)
	opts = require("nutriusterm.config").extend(opts)
	return theme.setup(opts)
end

---@param opts? nutriusterm.Config
function M.setup(opts)
	config.setup(opts)
end

return M
