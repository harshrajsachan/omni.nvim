local M = {}

function M.setup(palette)
	vim.cmd("highlight clear")
	vim.cmd("syntax reset")

	vim.g.colors_name = palette.name

	local set = vim.api.nvim_set_hl

	-- ============================================================================
	-- Background
	-- ============================================================================

	-- Set this to true before loading the colorscheme to use a black background.
	--
	-- vim.g.omnitheme_transparent = true
	--
	-- Normal:
	--   background_color = palette.bg
	--
	-- Transparent:
	--   background_color = "#000000"
	--
	local use_transparent_background = vim.g.omnitheme_transparent == true
	local background_color = use_transparent_background and "#000000" or palette.bg

	-- ============================================================================
	-- UI
	-- ============================================================================

	set(0, "Normal", {
		fg = palette.fg,
		bg = background_color,
	})

	set(0, "NormalNC", {
		fg = palette.fg,
		bg = background_color,
	})

	set(0, "NormalFloat", {
		fg = palette.fg,
		bg = background_color,
	})

	set(0, "FloatBorder", {
		fg = palette.border2,
		bg = background_color,
	})

	set(0, "FloatTitle", {
		fg = palette.accent,
		bg = background_color,
		bold = true,
	})

	-- ============================================================================
	-- Cursor
	-- ============================================================================

	local function set_cursor(color)
		set(0, "Cursor", {
			fg = palette.bg,
			bg = color,
		})
	end

	set_cursor(palette.cursor_normal)

	vim.api.nvim_create_augroup("OmniThemeCursor", {
		clear = true,
	})

	vim.api.nvim_create_autocmd("ModeChanged", {
		group = "OmniThemeCursor",
		callback = function()
			local mode = vim.api.nvim_get_mode().mode

			if mode == "n" then
				set_cursor(palette.cursor_normal)
			elseif mode:match("^i") then
				set_cursor(palette.cursor_insert)
			elseif mode:match("^v") or mode == "V" or mode == "\22" then
				set_cursor(palette.cursor_visual)
			elseif mode:match("^R") then
				set_cursor(palette.cursor_replace)
			elseif mode:match("^c") then
				set_cursor(palette.cursor_command)
			else
				set_cursor(palette.cursor_normal)
			end
		end,
	})

	set(0, "CursorLine", {
		bg = palette.bg1,
	})

	set(0, "CursorColumn", {
		bg = palette.bg3,
	})

	set(0, "ColorColumn", {
		bg = palette.bg3,
	})

	set(0, "Visual", {
		bg = palette.bg4,
	})

	set(0, "VisualNOS", {
		bg = palette.bg4,
	})

	set(0, "LineNr", {
		fg = palette.dim,
	})

	set(0, "CursorLineNr", {
		fg = palette.cursor,
		bold = true,
	})

	set(0, "SignColumn", {
		fg = palette.dim,
		bg = background_color,
	})

	set(0, "FoldColumn", {
		fg = palette.dim,
		bg = background_color,
	})

	set(0, "Folded", {
		fg = palette.muted,
		bg = palette.bg2,
	})

	set(0, "VertSplit", {
		fg = palette.border,
	})

	set(0, "WinSeparator", {
		fg = palette.border,
	})

	set(0, "StatusLine", {
		fg = palette.fg2,
		bg = palette.bg3,
	})

	set(0, "StatusLineNC", {
		fg = palette.muted,
		bg = palette.bg2,
	})

	set(0, "TabLine", {
		fg = palette.muted,
		bg = palette.bg2,
	})

	set(0, "TabLineFill", {
		bg = background_color,
	})

	set(0, "TabLineSel", {
		fg = palette.fg2,
		bg = palette.bg3,
		bold = true,
	})

	set(0, "Title", {
		fg = palette.accent,
		bold = true,
	})

	set(0, "Directory", {
		fg = palette.accent,
	})

	set(0, "NonText", {
		fg = palette.faint,
	})

	set(0, "SpecialKey", {
		fg = palette.faint,
	})

	set(0, "Whitespace", {
		fg = palette.faint,
	})

	set(0, "EndOfBuffer", {
		fg = palette.bg3,
	})

	set(0, "MatchParen", {
		fg = palette.accent,
		bg = palette.bg4,
		bold = true,
	})

	-- ============================================================================
	-- Popup Menu
	-- ============================================================================

	set(0, "Pmenu", {
		fg = palette.fg,
		bg = palette.bg2,
	})

	set(0, "PmenuSel", {
		fg = palette.bg,
		bg = palette.accent1,
		bold = true,
	})

	set(0, "PmenuSbar", {
		bg = palette.bg3,
	})

	set(0, "PmenuThumb", {
		bg = palette.faint,
	})

	set(0, "PmenuBorder", {
		fg = palette.border2,
		bg = palette.bg2,
	})

	-- ============================================================================
	-- Search
	-- ============================================================================

	set(0, "Search", {
		fg = palette.bg,
		bg = palette.accent1,
	})

	set(0, "IncSearch", {
		fg = palette.bg,
		bg = palette.accent,
		bold = true,
	})

	set(0, "CurSearch", {
		fg = palette.bg,
		bg = palette.accent,
		bold = true,
	})

	-- ============================================================================
	-- Vim Syntax
	-- ============================================================================

	set(0, "Comment", {
		fg = palette.muted,
		italic = true,
	})

	set(0, "Keyword", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "Statement", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "Conditional", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "Repeat", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "Label", {
		fg = palette.keyword,
	})

	set(0, "Exception", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "Type", {
		fg = palette.type,
		bold = true,
	})

	set(0, "StorageClass", {
		fg = palette.type,
	})

	set(0, "Structure", {
		fg = palette.type,
		bold = true,
	})

	set(0, "Typedef", {
		fg = palette.type,
		bold = true,
	})

	set(0, "Function", {
		fg = palette.func,
		bold = true,
	})

	set(0, "Identifier", {
		fg = palette.variable,
	})

	set(0, "Constant", {
		fg = palette.constant,
		bold = true,
	})

	set(0, "String", {
		fg = palette.string,
	})

	set(0, "Character", {
		fg = palette.string,
	})

	set(0, "Number", {
		fg = palette.number,
	})

	set(0, "Float", {
		fg = palette.number,
	})

	set(0, "Boolean", {
		fg = palette.boolean,
		bold = true,
	})

	set(0, "Operator", {
		fg = palette.operator,
	})

	set(0, "Delimiter", {
		fg = palette.punctuation,
	})

	set(0, "Special", {
		fg = palette.special,
	})

	set(0, "PreProc", {
		fg = palette.special,
	})

	set(0, "Include", {
		fg = palette.keyword,
		bold = true,
	})

	-- ============================================================================
	-- Tree-sitter: Comments
	-- ============================================================================

	set(0, "@comment", {
		fg = palette.muted,
		italic = true,
	})

	-- ============================================================================
	-- Tree-sitter: Keywords
	-- ============================================================================

	set(0, "@keyword", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "@keyword.function", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "@keyword.return", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "@keyword.operator", {
		fg = palette.operator,
		bold = true,
	})

	set(0, "@keyword.import", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "@keyword.export", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "@keyword.conditional", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "@keyword.repeat", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "@keyword.exception", {
		fg = palette.keyword,
		bold = true,
	})

	-- ============================================================================
	-- Tree-sitter: Types / Classes
	-- ============================================================================

	set(0, "@type", {
		fg = palette.type,
		bold = true,
	})

	set(0, "@type.builtin", {
		fg = palette.type,
	})

	set(0, "@type.definition", {
		fg = palette.type,
		bold = true,
	})

	set(0, "@type.qualifier", {
		fg = palette.type,
	})

	set(0, "@type.parameter", {
		fg = palette.type,
	})

	set(0, "@storageclass", {
		fg = palette.type,
	})

	set(0, "@attribute", {
		fg = palette.special,
	})

	set(0, "@constructor", {
		fg = palette.type,
		bold = true,
	})

	-- ============================================================================
	-- Tree-sitter: Functions / Methods
	-- ============================================================================

	set(0, "@function", {
		fg = palette.func,
		bold = true,
	})

	set(0, "@function.call", {
		fg = palette.func,
	})

	set(0, "@function.builtin", {
		fg = palette.func,
	})

	set(0, "@function.method", {
		fg = palette.func,
		bold = true,
	})

	set(0, "@function.method.call", {
		fg = palette.func,
	})

	set(0, "@method", {
		fg = palette.func,
		bold = true,
	})

	set(0, "@method.call", {
		fg = palette.func,
	})

	-- ============================================================================
	-- Tree-sitter: Variables / Parameters / Properties
	-- ============================================================================

	set(0, "@variable", {
		fg = palette.variable,
	})

	set(0, "@variable.builtin", {
		fg = palette.accent,
	})

	set(0, "@variable.parameter", {
		fg = palette.parameter,
		italic = true,
	})

	set(0, "@parameter", {
		fg = palette.parameter,
		italic = true,
	})

	set(0, "@variable.member", {
		fg = palette.property,
	})

	set(0, "@field", {
		fg = palette.property,
	})

	set(0, "@property", {
		fg = palette.property,
	})

	-- ============================================================================
	-- Tree-sitter: Constants
	-- ============================================================================

	set(0, "@constant", {
		fg = palette.constant,
		bold = true,
	})

	set(0, "@constant.builtin", {
		fg = palette.constant,
		bold = true,
	})

	set(0, "@constant.macro", {
		fg = palette.constant,
		bold = true,
	})

	-- ============================================================================
	-- Tree-sitter: Strings
	-- ============================================================================

	set(0, "@string", {
		fg = palette.string,
	})

	set(0, "@string.documentation", {
		fg = palette.string,
		italic = true,
	})

	set(0, "@string.escape", {
		fg = palette.accent,
	})

	set(0, "@string.special", {
		fg = palette.accent1,
	})

	set(0, "@string.regexp", {
		fg = palette.special,
	})

	set(0, "@character", {
		fg = palette.string,
	})

	set(0, "@character.special", {
		fg = palette.special,
	})

	-- ============================================================================
	-- Tree-sitter: Numbers / Booleans
	-- ============================================================================

	set(0, "@number", {
		fg = palette.number,
	})

	set(0, "@float", {
		fg = palette.number,
	})

	set(0, "@boolean", {
		fg = palette.boolean,
		bold = true,
	})

	-- ============================================================================
	-- Tree-sitter: Operators / Punctuation
	-- ============================================================================

	set(0, "@operator", {
		fg = palette.operator,
	})

	set(0, "@punctuation", {
		fg = palette.punctuation,
	})

	set(0, "@punctuation.bracket", {
		fg = palette.punctuation,
	})

	set(0, "@punctuation.delimiter", {
		fg = palette.punctuation,
	})

	set(0, "@punctuation.special", {
		fg = palette.special,
	})

	-- ============================================================================
	-- Tree-sitter: Namespace / Tags
	-- ============================================================================

	set(0, "@namespace", {
		fg = palette.special,
	})

	set(0, "@module", {
		fg = palette.special,
	})

	set(0, "@tag", {
		fg = palette.keyword,
		bold = true,
	})

	set(0, "@tag.attribute", {
		fg = palette.property,
	})

	set(0, "@tag.delimiter", {
		fg = palette.punctuation,
	})

	-- ============================================================================
	-- LSP Semantic Tokens
	--
	-- These prevent LSP semantic highlighting from collapsing everything back
	-- into generic colors after Tree-sitter has done its work.
	-- ============================================================================

	set(0, "@lsp.type.class", {
		fg = palette.type,
		bold = true,
	})

	set(0, "@lsp.type.struct", {
		fg = palette.type,
		bold = true,
	})

	set(0, "@lsp.type.enum", {
		fg = palette.type,
		bold = true,
	})

	set(0, "@lsp.type.interface", {
		fg = palette.type,
		bold = true,
	})

	set(0, "@lsp.type.type", {
		fg = palette.type,
	})

	set(0, "@lsp.type.typeParameter", {
		fg = palette.type,
	})

	set(0, "@lsp.type.function", {
		fg = palette.func,
		bold = true,
	})

	set(0, "@lsp.type.method", {
		fg = palette.func,
		bold = true,
	})

	set(0, "@lsp.type.parameter", {
		fg = palette.parameter,
		italic = true,
	})

	set(0, "@lsp.type.variable", {
		fg = palette.variable,
	})

	set(0, "@lsp.type.property", {
		fg = palette.property,
	})

	set(0, "@lsp.type.namespace", {
		fg = palette.special,
	})

	set(0, "@lsp.type.enumMember", {
		fg = palette.constant,
		bold = true,
	})

	set(0, "@lsp.type.typeAlias", {
		fg = palette.type,
		bold = true,
	})

	set(0, "@lsp.type.decorator", {
		fg = palette.special,
	})

	-- ============================================================================
	-- Diagnostics
	-- ============================================================================

	set(0, "DiagnosticError", {
		fg = palette.error,
	})

	set(0, "DiagnosticWarn", {
		fg = palette.warning,
	})

	set(0, "DiagnosticInfo", {
		fg = palette.info,
	})

	set(0, "DiagnosticHint", {
		fg = palette.hint,
	})

	set(0, "DiagnosticVirtualTextError", {
		fg = palette.error,
	})

	set(0, "DiagnosticVirtualTextWarn", {
		fg = palette.warning,
	})

	set(0, "DiagnosticVirtualTextInfo", {
		fg = palette.info,
	})

	set(0, "DiagnosticVirtualTextHint", {
		fg = palette.hint,
	})

	set(0, "DiagnosticUnderlineError", {
		undercurl = true,
		sp = palette.error,
	})

	set(0, "DiagnosticUnderlineWarn", {
		undercurl = true,
		sp = palette.warning,
	})

	set(0, "DiagnosticUnderlineInfo", {
		undercurl = true,
		sp = palette.info,
	})

	set(0, "DiagnosticUnderlineHint", {
		undercurl = true,
		sp = palette.hint,
	})

	-- ============================================================================
	-- GitSigns
	-- ============================================================================

	set(0, "GitSignsAdd", {
		fg = palette.git_add,
	})

	set(0, "GitSignsChange", {
		fg = palette.git_change,
	})

	set(0, "GitSignsDelete", {
		fg = palette.git_delete,
	})

	-- ============================================================================
	-- Diff
	-- ============================================================================

	set(0, "DiffAdd", {
		fg = palette.git_add,
		bg = palette.bg1,
	})

	set(0, "DiffChange", {
		fg = palette.git_change,
		bg = palette.bg1,
	})

	set(0, "DiffDelete", {
		fg = palette.git_delete,
		bg = palette.bg1,
	})

	set(0, "DiffText", {
		fg = palette.fg2,
		bg = palette.bg4,
		bold = true,
	})
end

return M
