local M = {}

local util = require("pria.util")

---@param opts? pria.Config
function M.setup(opts)
	opts = require("pria.config").extend(opts)

	local palettes = require("pria.palettes")
	local variant = palettes.get(opts.variant or "default")
	local resolved = palettes.resolve(opts.variant)

	---@class Palette
	local palette = resolved.palette

	---@class pria.ColorScheme: Palette
	local colors = vim.deepcopy(palette)

	colors.none = "NONE"

	-- fg2 may be omitted by a variant; in that case derive it from fg.
	if not (variant.palette and variant.palette.fg2 ~= nil) then
		colors.fg2 = util.mix(colors.fg, colors.bg, 0.06)
	end

	colors.constant = colors.constant or colors.fg
	colors.escape = colors.escape or colors.decorator
	colors.comment = colors.comment or util.mix(colors.fg2, colors.bg, 0.15)
	colors.faint = colors.faint or util.mix(colors.fg2, colors.bg, 0.62) -- line numbers, nontext, disabled
	colors.structure = colors.structure or util.darken(colors.member, 0.055)

	-- Faint color washes: an accent mixed over the background.
	local wash = function(color, amount)
		return util.mix(colors.bg, color, amount)
	end

	-- UI tokens derive from UI roles, never from syntax roles, so retuning
	-- syntax colors does not move selections, diffs, diagnostics or git signs.
	colors.selection = colors.selection or wash(colors.info, 0.28)
	colors.visual = colors.visual or colors.selection

	colors.success = colors.success or colors.string
	colors.error = colors.error or "#FF7A7A"
	colors.warning = colors.warning or "#E3B341"
	colors.info = colors.info or colors.keyword
	colors.hint = colors.hint or colors.type

	colors.search = colors.search or colors.decorator
	colors.search_bg = colors.search_bg or wash(colors.decorator, 0.14)
	colors.substitute = colors.substitute or colors.decorator
	colors.match = colors.match or colors.decorator
	colors.title = colors.title or colors.hint

	colors.git = colors.git or {
		add = colors.success,
		delete = colors.error,
		change = colors.hint,
	}

	colors.diff = colors.diff
		or {
			add = wash(colors.success, 0.16),
			change = wash(colors.info, 0.16),
			delete = wash(colors.error, 0.16),
			text = wash(colors.info, 0.22),
		}

	-- Inline diagnostics render as chips: a calm, desaturated accent for the
	-- text on a faint color-tinted background.
	local function annotation(accent)
		return util.desaturate(util.mix(colors.fg, accent, 0.6), 0.2)
	end

	colors.diagnostic_fg = colors.diagnostic_fg
		or {
			error = annotation(colors.error),
			warning = annotation(colors.warning),
			info = annotation(colors.info),
			hint = annotation(colors.hint),
		}
	colors.diagnostic_bg = colors.diagnostic_bg
		or {
			error = wash(colors.error, 0.18),
			warning = wash(colors.warning, 0.18),
			info = wash(colors.info, 0.18),
			hint = wash(colors.hint, 0.18),
		}

	if opts.terminal_colors then
		local terminal = {
			black = colors.bg,
			red = colors.error,
			green = colors.success,
			yellow = colors.warning,
			blue = colors.info,
			magenta = colors.decorator,
			cyan = colors.func,
			white = colors.fg,
		}

		local bright = 0.08
		for name, base in pairs({
			black = terminal.black,
			red = terminal.red,
			green = terminal.green,
			yellow = terminal.yellow,
			blue = terminal.blue,
			magenta = terminal.magenta,
			cyan = terminal.cyan,
			white = terminal.white,
		}) do
			terminal["bright_" .. name] = util.lighten(base, bright)
		end

		colors.terminal = terminal
	end

	-- Variant-level UI overrides: keep structural colors independent from syntax.
	if resolved.ui then
		colors = vim.tbl_deep_extend("force", colors, resolved.ui)
	end

	return colors
end

return M
