-- colors/aurum-night.lua
-- Port of Szymon Wilczek's au-aurum-night (szymonwilczek/au-themes)
-- Calibrated for low glare, low blue-light share, and zero italics.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end

vim.o.background = "dark"
vim.g.colors_name = "aurum-night"

local p = {
  -- Canvas & Chrome
  cursor            = "#dca032",
  bg_main           = "#12100e",
  bg_dim            = "#1c1815",
  bg_alt            = "#28221e",
  fg_main           = "#a9a18d",
  fg_dim            = "#61584a",
  fg_info           = "#c37b59",
  fg_alt            = "#87917a",
  fg_var            = "#aa8f55",
  bg_active         = "#3e3228",
  bg_inactive       = "#1c1815",
  border            = "#44382e",

  -- Chromatic Scale (from au-aurum-night-theme.el)
  red               = "#bc4c41", -- errors
  red_warmer        = "#9e5467", -- string literals
  red_cooler        = "#a44638", -- diff deletions
  red_faint         = "#84786a", -- brackets

  green             = "#d29165", -- primitive types
  green_warmer      = "#a14d27", -- constants & macros
  green_cooler      = "#aa762b", -- control keywords
  green_faint       = "#61584a", -- comments & docstrings

  yellow            = "#a97a3a", -- keyword alias
  yellow_warmer     = "#caa042", -- numbers & warnings
  yellow_cooler     = "#af7d65", -- preprocessor directives
  yellow_faint      = "#7a6e5c", -- tooltips & fringe

  blue              = "#98683c", -- function definitions
  blue_warmer       = "#b86965", -- function calls
  blue_cooler       = "#847a6c", -- operators
  blue_faint        = "#6b7c5a", -- built-in functions

  magenta           = "#d2956a", -- composite types (struct, enum, class)
  magenta_warmer    = "#b26457", -- extended library types
  magenta_cooler    = "#af7d65", -- special escapes
  magenta_faint     = "#61584a", -- inactive preprocessor blocks

  cyan_faint        = "#7b7061", -- punctuation delimiters

  -- Panels, Diffs & Selections
  bg_hl_line        = "#1e1915",
  bg_region         = "#403222",
  bg_paren_match    = "#3c3822",
  bg_completion     = "#2a241d",
  bg_popup          = "#181412",
  bg_hover          = "#372c24",
  bg_cyan_intense   = "#483614",
  bg_yellow_intense = "#583e10",
  bg_mode_active    = "#221c18",
  fg_mode_active    = "#b2a47e",
  fg_linenr         = "#62584c",

  bg_added          = "#1e3412",
  fg_added          = "#a0c57a",
  bg_changed        = "#362e08",
  fg_changed        = "#d5b759",
  bg_removed        = "#46140e",
  fg_removed        = "#eba69e",

  bg_err            = "#3a1410",
  bg_warning        = "#34260a",
  bg_info           = "#1e2c14",
}

local hi = function(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Core UI & Chrome
hi("Normal",          { fg = p.fg_main, bg = p.bg_main })
hi("NormalNC",        { fg = p.fg_main, bg = p.bg_main })
hi("NormalFloat",     { fg = p.fg_main, bg = p.bg_popup })
hi("FloatBorder",     { fg = p.border,  bg = p.bg_popup })
hi("FloatTitle",      { fg = p.yellow_warmer, bg = p.bg_popup })
hi("Cursor",          { fg = p.bg_main, bg = p.cursor })
hi("lCursor",         { fg = p.bg_main, bg = p.cursor })
hi("TermCursor",      { fg = p.bg_main, bg = p.cursor })
hi("CursorLine",      { bg = p.bg_hl_line })
hi("CursorColumn",    { bg = p.bg_hl_line })
hi("ColorColumn",     { bg = p.bg_dim })
hi("LineNr",          { fg = p.fg_linenr, bg = p.bg_main })
hi("CursorLineNr",    { fg = p.yellow_warmer, bg = p.bg_hl_line })
hi("SignColumn",      { fg = p.fg_dim,  bg = p.bg_main })
hi("FoldColumn",      { fg = p.fg_dim,  bg = p.bg_main })
hi("Folded",          { fg = p.fg_dim,  bg = p.bg_dim })
hi("WinSeparator",    { fg = p.border,  bg = p.bg_main })
hi("VertSplit",       { fg = p.border,  bg = p.bg_main })
hi("EndOfBuffer",     { fg = p.bg_dim })
hi("NonText",         { fg = p.bg_alt })
hi("Whitespace",      { fg = p.bg_alt })
hi("SpecialKey",      { fg = p.yellow_faint })

-- Selections, Search & Matching
hi("Visual",          { bg = p.bg_region })
hi("VisualNOS",       { bg = p.bg_region })
hi("Search",          { fg = p.fg_main, bg = p.bg_yellow_intense })
hi("IncSearch",       { fg = p.bg_main, bg = p.cursor })
hi("CurSearch",       { fg = p.bg_main, bg = p.cursor })
hi("Substitute",      { fg = p.bg_main, bg = p.fg_info })
hi("MatchParen",      { fg = p.yellow_warmer, bg = p.bg_paren_match })

-- Statusline, Tabline & Completion Menu
hi("StatusLine",      { fg = p.fg_mode_active, bg = p.bg_mode_active })
hi("StatusLineNC",    { fg = p.fg_dim,         bg = p.bg_inactive })
hi("TabLine",         { fg = p.fg_dim,         bg = p.bg_inactive })
hi("TabLineFill",     { bg = p.bg_dim })
hi("TabLineSel",      { fg = p.fg_mode_active, bg = p.bg_active })
hi("Pmenu",           { fg = p.fg_main,        bg = p.bg_popup })
hi("PmenuSel",        { fg = p.yellow_warmer,  bg = p.bg_completion })
hi("PmenuSbar",       { bg = p.bg_dim })
hi("PmenuThumb",      { bg = p.border })
hi("WildMenu",        { fg = p.yellow_warmer,  bg = p.bg_completion })

-- Messages & Prompts
hi("MsgArea",         { fg = p.fg_main })
hi("ModeMsg",         { fg = p.fg_mode_active })
hi("MoreMsg",         { fg = p.fg_info })
hi("Question",        { fg = p.yellow_warmer })
hi("WarningMsg",      { fg = p.yellow_warmer })
hi("ErrorMsg",        { fg = p.red })
hi("Directory",       { fg = p.blue })
hi("Title",           { fg = p.yellow_warmer })

-- Diffs & Git
hi("DiffAdd",         { fg = p.fg_added,   bg = p.bg_added })
hi("DiffChange",      { fg = p.fg_changed, bg = p.bg_changed })
hi("DiffDelete",      { fg = p.fg_removed, bg = p.bg_removed })
hi("DiffText",        { fg = p.fg_changed, bg = "#4a420e" })
hi("Added",           { fg = p.fg_added })
hi("Changed",         { fg = p.fg_changed })
hi("Removed",         { fg = p.fg_removed })

-- Diagnostics
hi("DiagnosticError",          { fg = p.red })
hi("DiagnosticWarn",           { fg = p.yellow_warmer })
hi("DiagnosticInfo",           { fg = p.fg_info })
hi("DiagnosticHint",           { fg = p.fg_alt })
hi("DiagnosticOk",             { fg = p.fg_added })
hi("DiagnosticVirtualTextError",{ fg = p.red,          bg = p.bg_err })
hi("DiagnosticVirtualTextWarn", { fg = p.yellow_warmer,bg = p.bg_warning })
hi("DiagnosticVirtualTextInfo", { fg = p.fg_info,      bg = p.bg_info })
hi("DiagnosticVirtualTextHint", { fg = p.fg_alt,       bg = p.bg_dim })
hi("DiagnosticUnderlineError",{ undercurl = true, sp = p.red })
hi("DiagnosticUnderlineWarn", { undercurl = true, sp = p.yellow_warmer })
hi("DiagnosticUnderlineInfo", { undercurl = true, sp = p.fg_info })
hi("DiagnosticUnderlineHint", { undercurl = true, sp = p.fg_alt })

-- Standard Vim Syntax Fallback Groups (all italic = false)
hi("Comment",         { fg = p.green_faint })
hi("Constant",        { fg = p.green_warmer })
hi("String",          { fg = p.red_warmer })
hi("Character",       { fg = p.red_warmer })
hi("Number",          { fg = p.yellow_warmer })
hi("Boolean",         { fg = p.green_warmer })
hi("Float",           { fg = p.yellow_warmer })
hi("Identifier",      { fg = p.fg_main })
hi("Function",        { fg = p.blue })
hi("Statement",       { fg = p.green_cooler })
hi("Conditional",     { fg = p.green_cooler })
hi("Repeat",          { fg = p.green_cooler })
hi("Label",           { fg = p.yellow })
hi("Operator",        { fg = p.blue_cooler })
hi("Keyword",         { fg = p.green_cooler })
hi("Exception",       { fg = p.green_cooler })
hi("PreProc",         { fg = p.yellow_cooler })
hi("Include",         { fg = p.yellow_cooler })
hi("Define",          { fg = p.yellow_cooler })
hi("Macro",           { fg = p.green_warmer })
hi("PreCondit",       { fg = p.yellow_cooler })
hi("Type",            { fg = p.green })
hi("StorageClass",    { fg = p.green_cooler })
hi("Structure",       { fg = p.magenta })
hi("Typedef",         { fg = p.magenta })
hi("Special",         { fg = p.magenta_cooler })
hi("SpecialChar",     { fg = p.magenta_cooler })
hi("Delimiter",       { fg = p.cyan_faint })
hi("SpecialComment",  { fg = p.yellow_faint })
hi("Todo",            { fg = p.yellow_warmer, bg = p.bg_yellow_intense })
hi("Underlined",      { underline = true })
hi("Error",           { fg = p.red, bg = p.bg_err })

-- Tree-sitter Highlight Groups (matching au-aurum-night mappings)
hi("@comment",               { fg = p.green_faint })
hi("@comment.documentation", { fg = p.green_faint })
hi("@comment.error",         { fg = p.red })
hi("@comment.warning",       { fg = p.yellow_warmer })
hi("@comment.todo",          { fg = p.yellow_warmer, bg = p.bg_yellow_intense })
hi("@comment.note",          { fg = p.fg_info })

hi("@constant",              { fg = p.green_warmer })
hi("@constant.builtin",      { fg = p.green_warmer })
hi("@constant.macro",        { fg = p.green_warmer })

hi("@string",                { fg = p.red_warmer })
hi("@string.escape",         { fg = p.magenta_cooler })
hi("@string.regexp",         { fg = p.yellow_cooler })
hi("@string.special",        { fg = p.magenta_cooler })
hi("@character",             { fg = p.red_warmer })
hi("@number",                { fg = p.yellow_warmer })
hi("@number.float",          { fg = p.yellow_warmer })
hi("@boolean",               { fg = p.green_warmer })

hi("@variable",              { fg = p.fg_main })
hi("@variable.builtin",      { fg = p.blue_faint })
hi("@variable.parameter",    { fg = p.fg_var })
hi("@variable.member",       { fg = p.fg_alt })
hi("@property",              { fg = p.fg_alt })

hi("@function",              { fg = p.blue })
hi("@function.call",         { fg = p.blue_warmer })
hi("@function.builtin",      { fg = p.blue_faint })
hi("@function.macro",        { fg = p.green_warmer })
hi("@function.method",       { fg = p.blue })
hi("@function.method.call",  { fg = p.blue_warmer })
hi("@constructor",           { fg = p.magenta })

hi("@keyword",               { fg = p.green_cooler })
hi("@keyword.function",      { fg = p.green_cooler })
hi("@keyword.operator",      { fg = p.green_cooler })
hi("@keyword.return",        { fg = p.green_cooler })
hi("@keyword.conditional",   { fg = p.green_cooler })
hi("@keyword.repeat",        { fg = p.green_cooler })
hi("@keyword.import",        { fg = p.yellow_cooler })
hi("@keyword.directive",     { fg = p.yellow_cooler })
hi("@keyword.directive.define", { fg = p.yellow_cooler })
hi("@keyword.storage",       { fg = p.green_cooler })
hi("@keyword.type",          { fg = p.green_cooler })

hi("@type",                  { fg = p.magenta })
hi("@type.builtin",          { fg = p.green })
hi("@type.definition",       { fg = p.magenta })
hi("@type.qualifier",        { fg = p.green_cooler })
hi("@attribute",             { fg = p.yellow_cooler })
hi("@module",                { fg = p.magenta_warmer })
hi("@label",                 { fg = p.yellow })

hi("@operator",              { fg = p.blue_cooler })
hi("@punctuation.delimiter", { fg = p.cyan_faint })
hi("@punctuation.bracket",   { fg = p.red_faint })
hi("@punctuation.special",   { fg = p.yellow_cooler })

-- Which-key & Snacks subtle integration
hi("WhichKey",               { fg = p.yellow_warmer })
hi("WhichKeyGroup",          { fg = p.blue })
hi("WhichKeyDesc",           { fg = p.fg_main })
hi("WhichKeySeparator",      { fg = p.cyan_faint })
hi("SnacksPickerMatch",      { fg = p.yellow_warmer })
hi("SnacksPickerDir",        { fg = p.fg_dim })
