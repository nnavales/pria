-- Petrol and diamond: a muted blue syntax variant. Low-chroma hues move from
-- sea-glass teal through deep petrol and sapphire to periwinkle, keeping
-- readable contrast on the dark background without vivid accents.
-- Colors marked LOCKED are settled; do not retune them.
---@type pria.Variant
return {
	background = "dark",
	palette = {
		-- default surfaces
		bg = "#1E2224",
		bg2 = "#181A1B",
		bg3 = "#2D3235",

		-- default text
		fg = "#AAB9BC", -- un paso más claro, menos apagado
		fg2 = "#7C8B8E", -- se retira de verdad

		-- default base colors
		blue = "#52ADC2", -- LOCKED: petrol, hue of #004B56 (211°) lifted for contrast
		cyan = "#e6fbff", -- functions, methods: snow, bright cold white
		sky = "#8fd8e8", -- types, builtin-types: sword steel with a clear cold blue sheen
		green = "#6BC4A8", -- strings, success, git add: sea glass aqua
		lilac = "#A3B0F0",
		silver = "#89A4AC", -- members, attributes: steel blue
		yellow = "#D6C27A",

		rose = "#F7ABD1",
		red = "#FF7A7A",
		orange = "#ECA25C",

		-- default roles
		keyword = "blue",
		func = "cyan",
		type = "sky",
		string = "green",
		number = "yellow",
		decorator = "lilac",
		member = "silver",
		constant = "fg",

		success = "green",
		warning = "yellow",
		error = "red",
		info = "blue",
		hint = "sky",

		structure = "#738388", -- delimiters/brackets/operators (derived from silver)
		comment = "#6a888f",
	},
	ui = {
		match = "#91B1BB", -- matching bracket/parens on hover (MatchParen): same hue as structure, brighter
	},
}
