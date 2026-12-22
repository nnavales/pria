local M = {}

local Util = require("pria.util")

local dir = vim.fn.fnamemodify(debug.getinfo(1, "S").source:sub(2), ":h")

local function is_hex(value)
	return type(value) == "string" and value:match("^#%x%x%x%x%x%x$") ~= nil
end

--- Resolve palette references (`keyword = "blue"`) into hex values.
---@param raw table<string, string>
---@return table<string, string>
local function resolve_palette(raw)
	local resolved = {}

	local function resolve(key, stack)
		if resolved[key] ~= nil then
			return resolved[key]
		end
		local value = raw[key]
		if value == nil then
			return nil
		end
		if is_hex(value) then
			resolved[key] = value
			return value
		end
		if type(value) ~= "string" then
			error(("pria: palette color %q must be a hex or a palette name"):format(key))
		end
		if stack[key] then
			error(("pria: palette reference cycle at %q"):format(key))
		end
		stack[key] = true
		local target = resolve(value, stack)
		if target == nil then
			error(("pria: palette color %q references unknown color %q"):format(key, value))
		end
		stack[key] = nil
		resolved[key] = target
		return target
	end

	for key in pairs(raw) do
		resolve(key, {})
	end

	return resolved
end

--- Resolve palette references inside ui overrides too.
---@param ui table
---@param palette table<string, string>
local function resolve_ui(ui, palette)
	for key, value in pairs(ui) do
		if type(value) == "table" then
			resolve_ui(value, palette)
		elseif type(value) == "string" and not is_hex(value) then
			local hex = palette[value]
			if hex == nil then
				error(("pria: ui.%s references unknown color %q"):format(key, value))
			end
			ui[key] = hex
		end
	end
end

---@return string[]
function M.names()
	local names = {}
	for file, kind in vim.fs.dir(dir) do
		if kind == "file" then
			local name = file:match("^(.-)%.lua$")
			if name and name ~= "init" then
				names[#names + 1] = name
			end
		end
	end
	table.sort(names)
	return names
end

---@param name string
---@return pria.Variant
function M.get(name)
	return Util.mod("pria.palettes." .. name)
end

--- Resolve a variant name into its background, complete palette and UI overrides.
---@param name? string
---@return { background: "dark"|"light", palette: table<string, string>, ui: pria.UI }
function M.resolve(name)
	name = name or "default"
	local names = M.names()
	if not vim.tbl_contains(names, name) then
		error(("pria: unknown variant %q (available: %s)"):format(name, table.concat(names, ", ")))
	end
	local base = M.get("default")
	local entry = name == "default" and base or M.get(name)

	-- Every palette must define at least the full default key set. Extra keys
	-- (additional base colors, tokens or aliases) are allowed.
	if name ~= "default" then
		if type(entry.palette) ~= "table" then
			error(("pria: variant %q has no palette table"):format(name))
		end
		local missing = {}
		for key in pairs(base.palette) do
			if entry.palette[key] == nil then
				missing[#missing + 1] = key
			end
		end
		if #missing > 0 then
			table.sort(missing)
			error(
				("pria: variant %q is missing default palette keys: %s"):format(name, table.concat(missing, ", "))
			)
		end
	end

	local raw_palette = vim.tbl_deep_extend("force", {}, base.palette, entry.palette)
	local palette = resolve_palette(raw_palette)
	local ui = vim.tbl_deep_extend("force", {}, base.ui or {}, entry.ui or {})
	resolve_ui(ui, palette)
	return {
		background = entry.background or base.background,
		palette = palette,
		ui = ui,
	}
end

return M
