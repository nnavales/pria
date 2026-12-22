local M = {}

---@type pria.HighlightsFn
function M.get(c, opts)
	return {
		["@comment"] = "Comment",
		["@comment.nospell"] = { fg = c.comment, style = opts.styles.comments },
		["@comment.error"] = { fg = c.error },
		["@comment.warning"] = { fg = c.warning },
		["@comment.info"] = { fg = c.info },
		["@comment.hint"] = { fg = c.hint },
		["@comment.note"] = { fg = c.hint },
		["@comment.todo"] = { fg = c.hint },

		["@string"] = "String",
		["@string.documentation"] = "@string",
		["@string.regexp"] = { fg = c.string },
		["@string.escape"] = { fg = c.decorator },

		["@character"] = "Character",
		["@character.printf"] = "@character",
		["@character.special"] = "@character",

		["@constant"] = "Constant",
		["@constant.builtin"] = { fg = c.number },
		["@constant.macro"] = "@constant",
		["@constant.regexp"] = "@constant",

		["@number"] = "Number",
		["@number.float"] = "Float",
		["@boolean"] = "Boolean",

		["@keyword"] = "Keyword",
		["@keyword.return"] = "@keyword",
		["@keyword.function"] = "@keyword",
		["@keyword.import"] = "@keyword",
		["@keyword.coroutine"] = "@keyword",
		["@keyword.operator"] = "@keyword",

		["@keyword.conditional"] = "@keyword",
		["@keyword.repeat"] = "Repeat",
		["@keyword.exception"] = "Exception",
		["@keyword.debug"] = "Debug",
		["@keyword.storage"] = "StorageClass",
		["@keyword.directive.define"] = "Define",
		["@keyword.directive"] = "PreCondit",

		["@type.qualifier"] = "@keyword",
		["@label"] = "Label",

		["@function"] = "Function",
		["@function.call"] = "@function",
		["@function.builtin"] = "@function",
		["@function.method"] = "@function",
		["@function.method.call"] = "@function",
		["@function.macro"] = "@function",

		["@constructor"] = "Function",
		["@constructor.lua"] = "@punctuation.bracket",

		["@attribute"] = "PreProc",
		["@attribute.builtin"] = "@attribute",
		["@annotation"] = "PreProc",
		["@decorator"] = "PreProc",

		["@type"] = "Type",
		["@type.builtin"] = "@type",
		["@type.definition"] = "@type",

		["@property"] = { fg = c.member },

		["@tag"] = { fg = c.type },
		["@tag.builtin"] = "@tag",
		["@tag.attribute"] = { fg = c.member },
		["@tag.delimiter"] = "Delimiter",

		["@variable"] = { fg = c.fg },
		["@variable.member"] = { fg = c.member },
		["@variable.parameter"] = "@variable",
		["@variable.parameter.builtin"] = "@variable",
		["@variable.builtin"] = { fg = c.fg, style = opts.styles.builtins },

		["@module"] = { fg = c.fg },
		["@module.builtin"] = { fg = c.fg },
		["@namespace.builtin"] = "@variable.builtin",

		["@identifier"] = "Identifier",

		["@operator"] = "Operator",

		["@punctuation.delimiter"] = "Delimiter",
		["@punctuation.bracket"] = "Delimiter",
		["@punctuation.special"] = { fg = c.decorator },
		["@punctuation.special.diff"] = { fg = c.structure },
		["@punctuation.bracket.regexp"] = "Delimiter",
		["@punctuation.special.markdown"] = { fg = c.structure },

		["@none"] = {},
		["@markup"] = "@none",

		["@markup.heading"] = "Title",
		["@markup.heading.1"] = { fg = c.blue },
		["@markup.heading.2"] = { fg = c.sky },
		["@markup.heading.3"] = { fg = c.cyan },
		["@markup.heading.4"] = { fg = c.green },
		["@markup.heading.5"] = { fg = c.rose },
		["@markup.heading.6"] = { fg = c.lilac },

		["@markup.link"] = { fg = c.faint },
		["@markup.link.label"] = { fg = c.sky },
		["@markup.link.label.symbol"] = { fg = c.sky },
		["@markup.link.url"] = { fg = c.blue, underline = true },

		["@markup.list"] = { fg = c.blue },
		["@markup.list.markdown"] = { fg = c.blue, bold = true },
		["@markup.list.checked"] = { fg = c.fg },
		["@markup.list.unchecked"] = { fg = c.faint },

		["@markup.raw"] = "String",
		["@markup.raw.markdown_inline"] = "@markup.raw",
		["@label.markdown"] = "@markup.raw",

		["@markup.italic"] = { italic = true },
		["@markup.strong"] = { bold = true },
		["@markup.emphasis"] = { italic = true },
		["@markup.underline"] = { underline = true },
		["@markup.strikethrough"] = { strikethrough = true },

		["@markup.environment"] = "Macro",
		["@markup.environment.name"] = "Type",
		["@markup.math"] = "Special",

		["@diff.plus"] = "DiffAdd",
		["@diff.minus"] = "DiffDelete",
		["@diff.delta"] = "DiffChange",

		["@tag.javascript"] = "@tag",

		["@attribute.diff"] = { fg = c.fg2 },
		["@parameter"] = { fg = c.fg },
		["@punctuation"] = { fg = c.structure },
		["@regexp"] = "String",
		["@symbol"] = "Identifier",
		["@text"] = { fg = c.fg },
		["@text.danger"] = { fg = c.error },
		["@text.diff.add"] = { fg = c.success, bg = c.diff.add, blend = 20 },
		["@text.diff.delete"] = { fg = c.error, bg = c.diff.delete, blend = 20 },
		["@text.emphasis"] = { italic = true },
		["@text.environment"] = "Macro",
		["@text.environment.name"] = "Type",
		["@text.math"] = "Special",
		["@text.note"] = "SpecialComment",
		["@text.strike"] = { strikethrough = true },
		["@text.strong"] = { bold = true },
		["@text.title"] = "Title",
		["@text.underline"] = { underline = true },
		["@text.uri"] = { fg = c.blue, underline = true },
		["@text.warning"] = { fg = c.warning },

		["@string.special"] = "String",
		["@string.special.symbol"] = "Identifier",
		["@string.special.url"] = { fg = c.blue, underline = true },
		["@float"] = "Number",
		["@keyword.conditional.ternary"] = "@keyword",
		["@conceal"] = "Conceal",
		["@markup.quote"] = { fg = c.fg },

		["@tag.attribute.tsx"] = "@tag.attribute",
		["@tag.delimiter.tsx"] = "@tag.delimiter",
		["@tag.tsx"] = "@tag",

		["@property.tsx"] = "@property",
		["@property.jsx"] = "@property",

		["@function.call.tsx"] = "@function.call",
		["@function.call.jsx"] = "@function.call",

		["@constructor.jsx"] = "@constructor",
		["@constructor.tsx"] = "@constructor",

		["@variable.parameter.tsx"] = "@variable.parameter",

		htmlArg = { fg = c.member },
		htmlBold = { bold = true },
		htmlEndTag = { fg = c.fg2 },
		htmlH1 = "Title",
		htmlH2 = "Title",
		htmlH3 = "Title",
		htmlH4 = "Title",
		htmlH5 = "Title",
		htmlItalic = { italic = true },
		htmlLink = "Underlined",
		htmlTag = { fg = c.fg2 },
		htmlTagN = { fg = c.fg },
		htmlTagName = { fg = c.type },
		tsxAttrib = { fg = c.member },
	}
end

return M
