local M = {}

local function build(opts)
	local colors = require("pria.colors").setup(opts)
	return require("pria.groups").setup(colors, opts), colors
end

local function apply(groups)
	for group, hl in pairs(groups) do
		hl = type(hl) == "string" and { link = hl } or hl
		vim.api.nvim_set_hl(0, group, hl)
	end
end

local function is_pria_colorscheme(name)
	return name == "pria" or type(name) == "string" and name:match("^pria%-") ~= nil
end

local function reapply()
	if not is_pria_colorscheme(vim.g.colors_name) then
		return
	end
	local groups = build(require("pria.config").extend())
	apply(groups)
end

local function watch()
	local augroup = vim.api.nvim_create_augroup("PriaHighlights", { clear = true })
	vim.api.nvim_create_autocmd("VimEnter", { group = augroup, callback = reapply })
	vim.api.nvim_create_autocmd("User", { group = augroup, pattern = "LazyLoad", callback = reapply })
	vim.api.nvim_create_autocmd("User", { group = augroup, pattern = "VeryLazy", callback = reapply })
end

---@param opts? pria.Config
function M.setup(opts)
	opts = require("pria.config").extend(opts)
	local groups, colors = build(opts)

	vim.cmd("highlight clear")

	if vim.fn.exists("syntax_on") == 1 then
		vim.cmd("syntax reset")
	end

	vim.o.termguicolors = true
	local variant = opts.variant or "default"
	vim.g.colors_name = (variant == "default") and "pria" or ("pria-" .. variant)

	apply(groups)

	if opts.terminal_colors then
		M.terminal(colors)
	end

	watch()
end

---@param colors pria.ColorScheme
function M.terminal(colors)
	vim.g.terminal_color_0 = colors.terminal.black
	vim.g.terminal_color_8 = colors.terminal.bright_black

	vim.g.terminal_color_7 = colors.terminal.white
	vim.g.terminal_color_15 = colors.terminal.bright_white

	vim.g.terminal_color_1 = colors.terminal.red
	vim.g.terminal_color_9 = colors.terminal.bright_red

	vim.g.terminal_color_2 = colors.terminal.green
	vim.g.terminal_color_10 = colors.terminal.bright_green

	vim.g.terminal_color_3 = colors.terminal.yellow
	vim.g.terminal_color_11 = colors.terminal.bright_yellow

	vim.g.terminal_color_4 = colors.terminal.blue
	vim.g.terminal_color_12 = colors.terminal.bright_blue

	vim.g.terminal_color_5 = colors.terminal.magenta
	vim.g.terminal_color_13 = colors.terminal.bright_magenta

	vim.g.terminal_color_6 = colors.terminal.cyan
	vim.g.terminal_color_14 = colors.terminal.bright_cyan
end

return M
