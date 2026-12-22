-- Default Pria palette.
--
-- The `palette` table is the single source of truth for this variant:
--   * Base colors are hex values (`blue`, `green`, `bg`, ...). Change one and
--     every role pointing to it moves.
--   * Semantic roles point to a base color by name (`keyword = "blue"`), or can
--     use a raw hex directly (`keyword = "#79BCF6"`).
-- Derived tokens (comment, faint, structure, selection, search, diff,
-- diagnostics...) live in colors.lua and can be overridden with `ui`.
---@type pria.Variant
return {
	background = "dark",
	palette = {
		-- surfaces
		bg = "#212527", -- main background
		bg2 = "#1C1F21", -- secondary background (recessed: floats, popups)
		bg3 = "#2A2F32", -- raised surface + separator lines (cursorline, borders, titles)

		-- text
		fg = "#D3D9DA", -- main text
		fg2 = "#8A9698", -- secondary text (seeds comment/faint)

		-- base colors: the shared well everything else points to
		blue = "#79BCF6",
		cyan = "#34DACA",
		sky = "#ACEAFE",
		green = "#89E28D",
		rose = "#F7ABD1",
		lilac = "#BFBAFA",
		silver = "#A8BEC2",
		yellow = "#E3B341",
		orange = "#ECA25C",
		red = "#FF7A7A",

		-- semantic roles: point at a base color, or set a hex directly
		keyword = "blue",
		func = "cyan",
		type = "sky",
		string = "green",
		number = "rose",
		decorator = "lilac",
		member = "silver",
		constant = "fg",

		success = "green",
		warning = "yellow",
		error = "red",
		info = "blue",
		hint = "sky",
	},
}
