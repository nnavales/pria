---@type pria.Variant
return {
	background = "dark",
	palette = {
		-- base colors: the shared well everything else points to
		blue = "#2AA5B5",
		sky = "#B9F2FF",
		cyan = "#34DACA",
		green = "#87D4A4",
		silver = "#93B4BD",
		yellow = "#E0CB7E",
		rose = "#E9ACC9",
		lilac = "#BFBAFA",
		orange = "#DCA474",
		red = "#F27E7E",

		-- semantic roles: point at a base color, or set a hex directly
		keyword = "blue",
		func = "cyan",
		type = "sky",
		string = "green",
		decorator = "lilac",
		member = "silver",
		constant = "fg",
		escape = "rose",
		number = "yellow",

		success = "green",
		warning = "yellow",
		error = "red",
		info = "blue",
		hint = "sky",

		-- default surfaces
		bg = "#212527",
		bg2 = "#1C1F21",
		bg3 = "#2A2F32",

		-- text
		fg = "#c8d4d5",
		fg2 = "#9AABAD",

		-- others
		structure = "#74959C",
		comment = "#7A8486",
	},
	ui = {
		match = "#A6D3DC",
	},
}
