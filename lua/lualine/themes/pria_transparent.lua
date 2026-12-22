local colors = require("pria.colors").setup()

local pria = {
	normal = {
		a = { fg = colors.type, bg = colors.bg, gui = "bold" },
		b = { fg = colors.fg, bg = colors.bg },
		c = { fg = colors.comment, bg = colors.bg },
	},
	insert = {
		a = { fg = colors.string, bg = colors.bg, gui = "bold" },
		b = { fg = colors.fg, bg = colors.bg },
		c = { fg = colors.comment, bg = colors.bg },
	},
	visual = {
		a = { fg = colors.number, bg = colors.bg, gui = "bold" },
		b = { fg = colors.fg, bg = colors.bg },
		c = { fg = colors.comment, bg = colors.bg },
	},
	replace = {
		a = { fg = colors.decorator, bg = colors.bg, gui = "bold" },
		b = { fg = colors.fg, bg = colors.bg },
		c = { fg = colors.comment, bg = colors.bg },
	},
	command = {
		a = { fg = colors.keyword, bg = colors.bg, gui = "bold" },
		b = { fg = colors.fg, bg = colors.bg },
		c = { fg = colors.comment, bg = colors.bg },
	},
	terminal = {
		a = { fg = colors.func, bg = colors.bg, gui = "bold" },
		b = { fg = colors.fg, bg = colors.bg },
		c = { fg = colors.comment, bg = colors.bg },
	},
	inactive = {
		a = { fg = colors.fg2, bg = colors.bg },
		b = { fg = colors.fg2, bg = colors.bg },
		c = { fg = colors.fg2, bg = colors.bg },
	},
}

return pria
