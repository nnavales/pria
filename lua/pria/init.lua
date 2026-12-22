require("pria.types")
local config = require("pria.config")

local M = {}

---@param opts? pria.Config
function M.load(opts)
	opts = require("pria.config").extend(opts)
	if opts.variant then
		config.options.variant = opts.variant
	end

	local variant = require("pria.palettes").resolve(config.options.variant)
	vim.o.background = variant.background
	return require("pria.theme").setup(opts)
end

---@param opts? pria.Config
function M.setup(opts)
	config.setup(opts)
	return M.load(opts)
end

--- Register the opt-in development commands (`PriaReload`, `PriaInspect`).
---@param opts? { reload?: boolean, inspect?: boolean }
function M.dev(opts)
	require("pria.dev").setup(opts)
end

return M
