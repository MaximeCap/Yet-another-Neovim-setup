-- Silver Point: grayscale scheme matching Rex's built-in "Silver Point" theme.
-- Code is told apart by brightness and style; only diagnostics, git and diff get soft hues.
-- Neovim re-sources this file whenever 'background' changes, so light/dark swap live.

vim.cmd.highlight("clear")
if vim.g.syntax_on then
	vim.cmd.syntax("reset")
end
vim.g.colors_name = "silver-point"

local dark = vim.o.background == "dark"

-- stylua: ignore
local p = dark and {
	bg      = "#131313", -- Rex terminal background
	surface = "#1a1a1a", -- floats, menus
	raised  = "#242424", -- cursorline, statusline
	border  = "#363636", -- separators, selection
	muted   = "#484848", -- line numbers, whitespace
	dim     = "#707070", -- comments, punctuation
	mid     = "#8e8e8e", -- strings, constants
	fg      = "#b4b4b4", -- text
	bright  = "#f4f4f4", -- keywords, functions, active items
	red     = "#c48a8a",
	yellow  = "#c4b08a",
	green   = "#8fa88f",
	blue    = "#8a9cb0",
	red_bg    = "#2a1c1c",
	green_bg  = "#1c261c",
	blue_bg   = "#1c2128",
} or {
	bg      = "#f4f4f4",
	surface = "#ebebeb",
	raised  = "#e2e2e2",
	border  = "#d0d0d0",
	muted   = "#b0b0b0",
	dim     = "#8e8e8e",
	mid     = "#5c5c5c",
	fg      = "#1a1a1a",
	bright  = "#000000",
	red     = "#9a4a4a",
	yellow  = "#8a6e2e",
	green   = "#4a6e4a",
	blue    = "#4a5e78",
	red_bg    = "#f2e0e0",
	green_bg  = "#e0ece0",
	blue_bg   = "#e0e6ee",
}

local groups = {
	-- Editor (transparent: Rex's background shows through)
	Normal = { fg = p.fg },
	NormalNC = { link = "Normal" },
	NormalFloat = { fg = p.fg, bg = p.surface },
	FloatBorder = { fg = p.border, bg = p.surface },
	FloatTitle = { fg = p.bright, bg = p.surface, bold = true },
	SignColumn = {},
	EndOfBuffer = { fg = p.bg },
	LineNr = { fg = p.muted },
	CursorLineNr = { fg = p.bright, bold = true },
	CursorLine = { bg = p.raised },
	CursorColumn = { link = "CursorLine" },
	ColorColumn = { bg = p.surface },
	FoldColumn = { fg = p.muted },
	Folded = { fg = p.dim, bg = p.surface },
	WinSeparator = { fg = p.border },
	VertSplit = { link = "WinSeparator" },
	Visual = { bg = p.border },
	VisualNOS = { link = "Visual" },
	Search = { fg = p.bg, bg = p.mid },
	IncSearch = { fg = p.bg, bg = p.bright },
	CurSearch = { link = "IncSearch" },
	Substitute = { link = "IncSearch" },
	MatchParen = { fg = p.bright, bg = p.border, bold = true },
	NonText = { fg = p.muted },
	Whitespace = { fg = p.muted },
	SpecialKey = { fg = p.muted },
	Conceal = { fg = p.dim },
	Directory = { fg = p.bright },
	Title = { fg = p.bright, bold = true },
	Question = { fg = p.fg },
	MoreMsg = { fg = p.fg },
	ModeMsg = { fg = p.fg, bold = true },
	ErrorMsg = { fg = p.red },
	WarningMsg = { fg = p.yellow },
	QuickFixLine = { bg = p.raised, bold = true },
	WildMenu = { link = "PmenuSel" },
	Cursor = { fg = p.bg, bg = p.bright },
	lCursor = { link = "Cursor" },
	TermCursor = { link = "Cursor" },

	-- Menus
	Pmenu = { fg = p.fg, bg = p.surface },
	PmenuSel = { fg = p.bright, bg = p.border, bold = true },
	PmenuSbar = { bg = p.surface },
	PmenuThumb = { bg = p.muted },
	PmenuKind = { fg = p.dim, bg = p.surface },
	PmenuExtra = { fg = p.dim, bg = p.surface },

	-- Status / tab lines
	StatusLine = { fg = p.fg, bg = p.raised },
	StatusLineNC = { fg = p.dim, bg = p.surface },
	TabLine = { fg = p.dim },
	TabLineFill = {},
	TabLineSel = { fg = p.bright, bold = true },
	WinBar = { fg = p.fg, bold = true },
	WinBarNC = { fg = p.dim },

	-- Syntax: hierarchy by brightness and style
	Comment = { fg = p.dim, italic = true },
	Constant = { fg = p.mid },
	String = { fg = p.mid },
	Character = { link = "String" },
	Number = { fg = p.mid },
	Boolean = { fg = p.mid, bold = true },
	Float = { link = "Number" },
	Identifier = { fg = p.fg },
	Function = { fg = p.bright },
	Statement = { fg = p.bright, bold = true },
	Keyword = { link = "Statement" },
	Conditional = { link = "Statement" },
	Repeat = { link = "Statement" },
	Label = { link = "Statement" },
	Exception = { link = "Statement" },
	Operator = { fg = p.dim },
	PreProc = { fg = p.fg, bold = true },
	Include = { link = "Statement" },
	Type = { fg = p.fg, italic = true },
	StorageClass = { link = "Statement" },
	Structure = { link = "Type" },
	Typedef = { link = "Type" },
	Special = { fg = p.fg },
	SpecialChar = { fg = p.bright },
	Delimiter = { fg = p.dim },
	SpecialComment = { fg = p.dim, bold = true, italic = true },
	Tag = { fg = p.bright },
	Underlined = { underline = true },
	Bold = { bold = true },
	Italic = { italic = true },
	Ignore = { fg = p.muted },
	Error = { fg = p.red },
	Todo = { fg = p.bg, bg = p.fg, bold = true },

	-- Treesitter
	["@variable"] = { fg = p.fg },
	["@variable.builtin"] = { fg = p.fg, italic = true },
	["@variable.parameter"] = { fg = p.fg, italic = true },
	["@variable.member"] = { fg = p.fg },
	["@property"] = { fg = p.fg },
	["@constant"] = { link = "Constant" },
	["@constant.builtin"] = { fg = p.mid, bold = true },
	["@module"] = { fg = p.fg, italic = true },
	["@string"] = { link = "String" },
	["@string.escape"] = { fg = p.fg },
	["@string.special"] = { fg = p.fg },
	["@character"] = { link = "String" },
	["@number"] = { link = "Number" },
	["@boolean"] = { link = "Boolean" },
	["@function"] = { link = "Function" },
	["@function.builtin"] = { fg = p.bright, italic = true },
	["@function.call"] = { fg = p.fg },
	["@function.method.call"] = { fg = p.fg },
	["@constructor"] = { fg = p.bright },
	["@keyword"] = { link = "Keyword" },
	["@keyword.return"] = { fg = p.bright, bold = true, italic = true },
	["@operator"] = { link = "Operator" },
	["@punctuation"] = { link = "Delimiter" },
	["@punctuation.bracket"] = { link = "Delimiter" },
	["@punctuation.delimiter"] = { link = "Delimiter" },
	["@type"] = { link = "Type" },
	["@type.builtin"] = { fg = p.mid, italic = true },
	["@attribute"] = { fg = p.dim },
	["@tag"] = { link = "Tag" },
	["@tag.attribute"] = { fg = p.fg, italic = true },
	["@tag.delimiter"] = { link = "Delimiter" },
	["@comment"] = { link = "Comment" },
	["@comment.error"] = { fg = p.red, bold = true },
	["@comment.warning"] = { fg = p.yellow, bold = true },
	["@comment.todo"] = { link = "Todo" },
	["@comment.note"] = { fg = p.blue, bold = true },
	["@markup.heading"] = { link = "Title" },
	["@markup.strong"] = { bold = true },
	["@markup.italic"] = { italic = true },
	["@markup.strikethrough"] = { strikethrough = true },
	["@markup.link"] = { fg = p.fg, underline = true },
	["@markup.link.url"] = { fg = p.mid, underline = true },
	["@markup.raw"] = { fg = p.mid },
	["@markup.list"] = { fg = p.dim },
	["@diff.plus"] = { fg = p.green },
	["@diff.minus"] = { fg = p.red },
	["@diff.delta"] = { fg = p.blue },

	-- LSP semantic tokens
	["@lsp.type.variable"] = {},
	["@lsp.type.parameter"] = { link = "@variable.parameter" },
	["@lsp.type.property"] = { link = "@property" },
	["@lsp.type.function"] = { link = "@function" },
	["@lsp.type.method"] = { link = "@function" },
	["@lsp.type.namespace"] = { link = "@module" },
	["@lsp.type.type"] = { link = "@type" },
	["@lsp.type.class"] = { link = "@type" },
	["@lsp.type.keyword"] = { link = "@keyword" },
	["@lsp.type.comment"] = {},
	["@lsp.mod.deprecated"] = { strikethrough = true },
	LspReferenceText = { bg = p.raised },
	LspReferenceRead = { bg = p.raised },
	LspReferenceWrite = { bg = p.raised, underline = true },
	LspInlayHint = { fg = p.muted, italic = true },
	LspSignatureActiveParameter = { fg = p.bright, bold = true, underline = true },

	-- Diagnostics (soft accents)
	DiagnosticError = { fg = p.red },
	DiagnosticWarn = { fg = p.yellow },
	DiagnosticInfo = { fg = p.blue },
	DiagnosticHint = { fg = p.dim },
	DiagnosticOk = { fg = p.green },
	DiagnosticUnderlineError = { undercurl = true, sp = p.red },
	DiagnosticUnderlineWarn = { undercurl = true, sp = p.yellow },
	DiagnosticUnderlineInfo = { undercurl = true, sp = p.blue },
	DiagnosticUnderlineHint = { undercurl = true, sp = p.dim },
	DiagnosticUnnecessary = { fg = p.muted },
	DiagnosticDeprecated = { strikethrough = true },

	-- Diff / git
	Added = { fg = p.green },
	Changed = { fg = p.blue },
	Removed = { fg = p.red },
	DiffAdd = { bg = p.green_bg },
	DiffChange = { bg = p.blue_bg },
	DiffDelete = { fg = p.red, bg = p.red_bg },
	DiffText = { bg = p.border, bold = true },
	GitSignsAdd = { fg = p.green },
	GitSignsChange = { fg = p.blue },
	GitSignsDelete = { fg = p.red },

	-- Spell
	SpellBad = { undercurl = true, sp = p.red },
	SpellCap = { undercurl = true, sp = p.yellow },
	SpellLocal = { undercurl = true, sp = p.blue },
	SpellRare = { undercurl = true, sp = p.dim },

	-- Plugins
	InclineNormal = { fg = p.bright, bg = p.surface, bold = true },
	InclineNormalNC = { fg = p.dim, bg = p.surface },
	BlinkCmpMenu = { link = "Pmenu" },
	BlinkCmpMenuBorder = { link = "FloatBorder" },
	BlinkCmpMenuSelection = { link = "PmenuSel" },
	BlinkCmpLabelMatch = { fg = p.bright, bold = true },
	BlinkCmpLabelDeprecated = { fg = p.dim, strikethrough = true },
	BlinkCmpKind = { fg = p.dim },
	BlinkCmpSource = { fg = p.muted },
	BlinkCmpGhostText = { fg = p.muted, italic = true },
	BlinkCmpDoc = { link = "NormalFloat" },
	BlinkCmpDocBorder = { link = "FloatBorder" },
	BlinkCmpSignatureHelp = { link = "NormalFloat" },
	BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },
	SnacksNormal = { link = "NormalFloat" },
	SnacksPickerMatch = { fg = p.bright, bold = true },
	SnacksPickerDir = { fg = p.dim },
	SnacksIndent = { fg = p.raised },
	SnacksIndentScope = { fg = p.muted },
	OilDir = { fg = p.bright, bold = true },
}

for name, spec in pairs(groups) do
	vim.api.nvim_set_hl(0, name, spec)
end

-- Terminal buffers use the same palette as Rex.
-- stylua: ignore
local term = dark
	and { p.surface, p.fg, p.dim, p.fg, p.dim, p.fg, p.dim, p.fg, p.dim, p.bright, p.fg, p.bright, p.fg, p.bright, p.fg, p.bright }
	or  { p.fg, p.mid, p.dim, p.mid, p.dim, p.mid, p.dim, p.dim, p.mid, p.fg, p.mid, p.fg, p.mid, p.fg, p.mid, p.bg }
for i, c in ipairs(term) do
	vim.g["terminal_color_" .. (i - 1)] = c
end
