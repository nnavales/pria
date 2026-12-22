local colors = require("pria.colors").setup()

local pria = {
	normal = {
		a = { fg = colors.bg, bg = colors.type, gui = "bold" },
		b = { fg = colors.fg, bg = colors.bg2 },
		c = { fg = colors.comment, bg = colors.bg2 },
	},
	insert = {
		a = { fg = colors.bg, bg = colors.string, gui = "bold" },
		b = { fg = colors.fg, bg = colors.bg2 },
		c = { fg = colors.comment, bg = colors.bg2 },
	},
	visual = {
		a = { fg = colors.bg, bg = colors.number, gui = "bold" },
		b = { fg = colors.fg, bg = colors.bg2 },
		c = { fg = colors.comment, bg = colors.bg2 },
	},
	replace = {
		a = { fg = colors.bg, bg = colors.decorator, gui = "bold" },
		b = { fg = colors.fg, bg = colors.bg2 },
		c = { fg = colors.comment, bg = colors.bg2 },
	},
	command = {
		a = { fg = colors.bg, bg = colors.keyword, gui = "bold" },
		b = { fg = colors.fg, bg = colors.bg2 },
		c = { fg = colors.comment, bg = colors.bg2 },
	},
	terminal = {
		a = { fg = colors.bg, bg = colors.func, gui = "bold" },
		b = { fg = colors.fg, bg = colors.bg2 },
		c = { fg = colors.comment, bg = colors.bg2 },
	},
	inactive = {
		a = { fg = colors.fg2, bg = colors.bg2 },
		b = { fg = colors.fg2, bg = colors.bg2 },
		c = { fg = colors.fg2, bg = colors.bg2 },
	},
}

return pria
