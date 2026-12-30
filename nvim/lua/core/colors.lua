-- Fixed OLED Nocturne color scheme.
-- No pywal, Matugen, or wallpaper dependencies.

local M = {}

M.colors = {
	-- Base
	background = "#000000",
	foreground = "#DCE7F5",
	cursor = "#F5A9D0",

	-- Surfaces
	black = "#0B101A",
	surface = "#0B101A",
	surface_alt = "#111A2A",
	surface_high = "#192740",

	-- Borders and muted text
	border = "#26344B",
	subtle = "#52617A",
	muted = "#7E8AA3",
	cmt = "#7E8AA3",

	-- Main accents
	red = "#DB5F77",
	green = "#72CC6D",
	yellow = "#E0B860",
	blue = "#6792E0",
	magenta = "#B77DE0",
	cyan = "#5BB7C8",
	orange = "#DE9060",
	pink = "#D97698",

	-- Bright variants
	brblack = "#52617A",
	brred = "#E87B8E",
	brgreen = "#9AE18D",
	bryellow = "#EAC87F",
	brblue = "#86AAE8",
	brmagenta = "#D09BEA",
	brcyan = "#7BCBD5",
	brwhite = "#F3F6FC",
}

function M.apply()
	local c = M.colors
	local hi = vim.api.nvim_set_hl

	vim.o.background = "dark"
	vim.g.colors_name = "oled_nocturne"

	-- ── Core editor ────────────────────────────────────────────────

	hi(0, "Normal", { fg = c.foreground, bg = c.background })
	hi(0, "NormalNC", { fg = c.foreground, bg = c.background })
	hi(0, "NormalFloat", { fg = c.foreground, bg = c.surface })
	hi(0, "FloatBorder", { fg = c.border, bg = c.surface })
	hi(0, "FloatTitle", { fg = c.cyan, bg = c.surface, bold = true })
	hi(0, "FloatFooter", { fg = c.muted, bg = c.surface })
	hi(0, "EndOfBuffer", { fg = c.background, bg = c.background })
	hi(0, "Cursor", { fg = c.background, bg = c.cursor })
	hi(0, "CursorLine", { bg = "#080D16" })
	hi(0, "CursorLineNr", { fg = c.yellow, bold = true })
	hi(0, "LineNr", { fg = c.subtle })
	hi(0, "SignColumn", { bg = c.background })
	hi(0, "FoldColumn", { fg = c.subtle, bg = c.background })
	hi(0, "ColorColumn", { bg = "#080D16" })
	hi(0, "WinSeparator", { fg = c.border, bg = c.background })
	hi(0, "VertSplit", { fg = c.border, bg = c.background })
	hi(0, "NonText", { fg = c.subtle })
	hi(0, "Whitespace", { fg = c.border })
	hi(0, "MatchParen", { fg = c.cyan, bg = c.surface_high, bold = true })
	hi(0, "Directory", { fg = c.blue, bold = true })
	hi(0, "Title", { fg = c.cyan, bold = true })
	hi(0, "Question", { fg = c.green, bold = true })
	hi(0, "MoreMsg", { fg = c.green })
	hi(0, "WarningMsg", { fg = c.yellow })
	hi(0, "ErrorMsg", { fg = c.red, bold = true })
	hi(0, "ModeMsg", { fg = c.foreground })

	-- ── Selection and search ───────────────────────────────────────

	hi(0, "Visual", { bg = c.surface_high })
	hi(0, "VisualNOS", { bg = c.surface_high })
	hi(0, "Search", { fg = c.background, bg = c.yellow, bold = true })
	hi(0, "IncSearch", { fg = c.background, bg = c.cyan, bold = true })
	hi(0, "Substitute", { fg = c.background, bg = c.red })

	-- ── Traditional syntax groups ──────────────────────────────────

	hi(0, "Comment", { fg = c.muted, italic = true })
	hi(0, "String", { fg = c.green })
	hi(0, "Character", { fg = c.green })
	hi(0, "Number", { fg = c.orange })
	hi(0, "Boolean", { fg = c.magenta })
	hi(0, "Float", { fg = c.orange })
	hi(0, "Function", { fg = c.blue })
	hi(0, "Keyword", { fg = c.magenta })
	hi(0, "Operator", { fg = c.cyan })
	hi(0, "Type", { fg = c.yellow })
	hi(0, "Constant", { fg = c.orange })
	hi(0, "Identifier", { fg = c.foreground })
	hi(0, "PreProc", { fg = c.pink })
	hi(0, "Special", { fg = c.cyan })
	hi(0, "Statement", { fg = c.magenta })
	hi(0, "Delimiter", { fg = c.muted })

	-- ── Tree-sitter syntax captures ────────────────────────────────

	hi(0, "@comment", { fg = c.muted, italic = true })
	hi(0, "@string", { fg = c.green })
	hi(0, "@string.escape", { fg = c.cyan })
	hi(0, "@character", { fg = c.green })
	hi(0, "@number", { fg = c.orange })
	hi(0, "@boolean", { fg = c.magenta })
	hi(0, "@constant", { fg = c.orange })
	hi(0, "@constant.builtin", { fg = c.orange, italic = true })
	hi(0, "@function", { fg = c.blue })
	hi(0, "@function.call", { fg = c.blue })
	hi(0, "@function.method", { fg = c.blue })
	hi(0, "@keyword", { fg = c.magenta })
	hi(0, "@keyword.function", { fg = c.pink, bold = true })
	hi(0, "@keyword.return", { fg = c.magenta, bold = true })
	hi(0, "@type", { fg = c.yellow })
	hi(0, "@type.builtin", { fg = c.yellow, italic = true })
	hi(0, "@constructor", { fg = c.cyan })
	hi(0, "@variable", { fg = c.foreground })
	hi(0, "@variable.builtin", { fg = c.orange })
	hi(0, "@variable.parameter", { fg = c.pink })
	hi(0, "@property", { fg = c.cyan })
	hi(0, "@field", { fg = c.cyan })
	hi(0, "@operator", { fg = c.cyan })
	hi(0, "@punctuation", { fg = c.muted })
	hi(0, "@tag", { fg = c.red })
	hi(0, "@tag.attribute", { fg = c.yellow })
	hi(0, "@tag.delimiter", { fg = c.muted })
	hi(0, "@attribute", { fg = c.pink, italic = true })
	hi(0, "@module", { fg = c.orange })
	hi(0, "@label", { fg = c.magenta })

	-- ── Diagnostics ────────────────────────────────────────────────

	hi(0, "DiagnosticError", { fg = c.red })
	hi(0, "DiagnosticWarn", { fg = c.yellow })
	hi(0, "DiagnosticInfo", { fg = c.blue })
	hi(0, "DiagnosticHint", { fg = c.cyan })
	hi(0, "DiagnosticVirtualTextError", { fg = c.red, bg = "#160B12" })
	hi(0, "DiagnosticVirtualTextWarn", { fg = c.yellow, bg = "#171208" })
	hi(0, "DiagnosticVirtualTextInfo", { fg = c.blue, bg = "#0B1220" })
	hi(0, "DiagnosticVirtualTextHint", { fg = c.cyan, bg = "#09151B" })
	hi(0, "DiagnosticUnderlineError", { undercurl = true, sp = c.red })
	hi(0, "DiagnosticUnderlineWarn", { undercurl = true, sp = c.yellow })
	hi(0, "DiagnosticUnderlineInfo", { undercurl = true, sp = c.blue })
	hi(0, "DiagnosticUnderlineHint", { undercurl = true, sp = c.cyan })

	-- ── Git and diff ───────────────────────────────────────────────

	hi(0, "DiffAdd", { fg = c.green, bg = "#081A12" })
	hi(0, "DiffChange", { fg = c.blue, bg = "#0A1424" })
	hi(0, "DiffDelete", { fg = c.red, bg = "#1B0A11" })
	hi(0, "DiffText", { fg = c.cyan, bg = "#102033", bold = true })
	hi(0, "GitSignsAdd", { fg = c.green })
	hi(0, "GitSignsChange", { fg = c.yellow })
	hi(0, "GitSignsDelete", { fg = c.red })

	-- ── Completion and popup menus ─────────────────────────────────

	hi(0, "Pmenu", { fg = c.foreground, bg = c.surface })
	hi(0, "PmenuSel", { fg = c.cyan, bg = c.surface_high, bold = true })
	hi(0, "PmenuSbar", { bg = c.surface_alt })
	hi(0, "PmenuThumb", { bg = c.blue })
	hi(0, "PmenuKind", { fg = c.magenta })
	hi(0, "PmenuExtra", { fg = c.muted })

	-- ── Folds ──────────────────────────────────────────────────────

	hi(0, "Folded", { fg = c.muted, bg = c.surface })

	-- ── Telescope ──────────────────────────────────────────────────

	hi(0, "TelescopeNormal", { fg = c.foreground, bg = c.surface })
	hi(0, "TelescopeBorder", { fg = c.border, bg = c.surface })
	hi(0, "TelescopePromptNormal", { fg = c.foreground, bg = c.surface_alt })
	hi(0, "TelescopePromptBorder", { fg = c.cyan, bg = c.surface_alt })
	hi(0, "TelescopeResultsBorder", { fg = c.border, bg = c.surface })
	hi(0, "TelescopePreviewBorder", { fg = c.border, bg = c.surface })
	hi(0, "TelescopeSelection", { fg = c.foreground, bg = c.surface_high })
	hi(0, "TelescopeMatching", { fg = c.yellow, bold = true })

	-- ── NvimTree ───────────────────────────────────────────────────

	hi(0, "NvimTreeNormal", { fg = c.foreground, bg = c.background })
	hi(0, "NvimTreeNormalNC", { fg = c.foreground, bg = c.background })
	hi(0, "NvimTreeWinSeparator", { fg = c.border, bg = c.background })
	hi(0, "NvimTreeFolderIcon", { fg = c.blue })
	hi(0, "NvimTreeFolderName", { fg = c.blue })
	hi(0, "NvimTreeOpenedFolderName", { fg = c.cyan, bold = true })
	hi(0, "NvimTreeRootFolder", { fg = c.magenta, bold = true })
	hi(0, "NvimTreeGitDirty", { fg = c.yellow })
	hi(0, "NvimTreeGitNew", { fg = c.green })
	hi(0, "NvimTreeGitDeleted", { fg = c.red })

	hi(0, "NvimTreeFolderName", { fg = c.blue })
	hi(0, "NvimTreeEmptyFolderName", { fg = c.subtle })
	hi(0, "NvimTreeOpenedFolderName", { fg = c.cyan, bold = true })
	hi(0, "NvimTreeSymlinkFolderName", { fg = c.cyan })
	hi(0, "NvimTreeRootFolder", { fg = c.magenta, bold = true })
	hi(0, "NvimTreeFolderIcon", { fg = c.blue })
	hi(0, "NvimTreeOpenedFolderIcon", { fg = c.cyan })
	hi(0, "NvimTreeClosedFolderIcon", { fg = c.blue })
	hi(0, "NvimTreeIndentMarker", { fg = "#343A45" })

	hi(0, "NvimTreeExecFile", { fg = c.green, bold = true })
	hi(0, "NvimTreeImageFile", { fg = c.magenta })
	hi(0, "NvimTreeSpecialFile", { fg = c.yellow })
	hi(0, "NvimTreeSymlink", { fg = c.cyan, italic = true })

	hi(0, "NvimTreeGitNewIcon", { fg = c.green })
	hi(0, "NvimTreeGitStagedIcon", { fg = c.green })
	hi(0, "NvimTreeGitDirtyIcon", { fg = c.orange })
	hi(0, "NvimTreeGitDeletedIcon", { fg = c.red })
	hi(0, "NvimTreeGitRenamedIcon", { fg = c.cyan })
	hi(0, "NvimTreeGitIgnoredIcon", { fg = c.subtle })
	hi(0, "NvimTreeGitMergeIcon", { fg = c.magenta })

	hi(0, "NvimTreeGitFileNewHL", { fg = c.green })
	hi(0, "NvimTreeGitFileStagedHL", { fg = c.green })
	hi(0, "NvimTreeGitFileDirtyHL", { fg = c.orange })
	hi(0, "NvimTreeGitFileDeletedHL", { fg = c.red })
	hi(0, "NvimTreeGitFileRenamedHL", { fg = c.cyan })
	hi(0, "NvimTreeGitFileIgnoredHL", { fg = c.subtle })
	hi(0, "NvimTreeGitFileMergeHL", { fg = c.magenta })

	hi(0, "NvimTreeModifiedIcon", { fg = c.yellow })
	hi(0, "NvimTreeModifiedFileHL", { fg = c.yellow })
	hi(0, "NvimTreeOpenedHL", { fg = c.cyan })
	hi(0, "NvimTreeHiddenIcon", { fg = c.subtle })

	-- ── Indent blankline ───────────────────────────────────────────

	hi(0, "IblIndent", { fg = "#263044" })
	hi(0, "IblScope", { fg = c.blue })

	-- ── Treesitter sticky context ──────────────────────────────────

	hi(0, "TreesitterContext", { fg = c.foreground, bg = c.background })
	hi(0, "TreesitterContextLineNumber", { fg = c.subtle, bg = c.background })
	hi(0, "TreesitterContextSeparator", { fg = c.border, bg = c.background })
	hi(0, "TreesitterContextBottom", { bg = c.background, sp = c.border, underline = true })

	-- ── Which-key ──────────────────────────────────────────────────

	hi(0, "WhichKey", { fg = c.cyan })
	hi(0, "WhichKeyGroup", { fg = c.blue })
	hi(0, "WhichKeyDesc", { fg = c.foreground })
	hi(0, "WhichKeySeparator", { fg = c.subtle })
	hi(0, "WhichKeyFloat", { fg = c.foreground, bg = c.surface })

	-- ── Notifications ──────────────────────────────────────────────

	hi(0, "NotifyBackground", { bg = c.surface })
	hi(0, "NotifyERRORBorder", { fg = c.red, bg = c.surface })
	hi(0, "NotifyWARNBorder", { fg = c.yellow, bg = c.surface })
	hi(0, "NotifyINFOBorder", { fg = c.blue, bg = c.surface })
	hi(0, "NotifyDEBUGBorder", { fg = c.muted, bg = c.surface })
	hi(0, "NotifyTRACEBorder", { fg = c.magenta, bg = c.surface })

	-- ── Heirline statusline ─────────────────────────────────────────

	hi(0, "HeirlineMode", { fg = c.background, bg = c.green, bold = true })
	hi(0, "HeirlineModeInsert", { fg = c.background, bg = c.blue, bold = true })
	hi(0, "HeirlineModeVisual", { fg = c.background, bg = c.magenta, bold = true })
	hi(0, "HeirlineModeCmd", { fg = c.background, bg = c.yellow, bold = true })
	hi(0, "HeirlineModeReplace", { fg = c.background, bg = c.red, bold = true })
	hi(0, "HeirlineGit", { fg = c.magenta, bg = c.surface })
	hi(0, "HeirlineFile", { fg = c.foreground, bg = c.surface })
	hi(0, "HeirlineLSP", { fg = c.cyan, bg = c.surface })
	hi(0, "HeirlinePos", { fg = c.foreground, bg = c.surface_alt })
	hi(0, "HeirlinePosEnd", { fg = c.background, bg = c.blue, bold = true })
	hi(0, "HeirlineTabBufActive", { fg = "#EAF2FF", bg = "#172B49", bold = true })
	hi(0, "HeirlineTabBufInactive", { fg = "#9AADC9", bg = "#0D1727" })
	hi(0, "HeirlineTabBufModified", { fg = "#F4C542", bg = "#0D1727" })
	hi(0, "HeirlineTabBufCloseActive", { fg = "#FF6685", bg = "#172B49" })
	hi(0, "HeirlineTabBufCloseInactive", { fg = "#D45A75", bg = "#0D1727" })
	hi(0, "HeirlineTabSeparator", { fg = "#52617A", bg = "#000000" })
	hi(0, "HeirlineTabSep", { fg = "#526D91", bg = "#000000" })
	hi(0, "HeirlineTablineOffset", { fg = "#9AADC9", bg = "#000000" })
	hi(0, "TabLine", { fg = "#9AADC9", bg = "#000000" })
	hi(0, "TabLineFill", { bg = "#000000" })
	hi(0, "HeirlineSepModeToBlack", { fg = c.green, bg = c.surface })
	hi(0, "HeirlineSepInsertToBlack", { fg = c.blue, bg = c.surface })
	hi(0, "HeirlineSepVisualToBlack", { fg = c.magenta, bg = c.surface })
	hi(0, "HeirlineSepCmdToBlack", { fg = c.yellow, bg = c.surface })
	hi(0, "HeirlineSepReplaceToBlack", { fg = c.red, bg = c.surface })
	hi(0, "HeirlineSepBlackToGray", { fg = c.surface, bg = c.surface_alt })
	hi(0, "HeirlineSepGrayToEnd", { fg = c.surface_alt, bg = c.background })
	hi(0, "HeirlineFill", { fg = c.subtle, bg = c.background })

	-- ── Statusline defaults ────────────────────────────────────────

	hi(0, "StatusLine", { fg = c.foreground, bg = c.surface })
	hi(0, "StatusLineNC", { fg = c.muted, bg = c.background })
	hi(0, "TabLine", { fg = c.muted, bg = c.background })
	hi(0, "TabLineSel", { fg = c.foreground, bg = c.surface, bold = true })
	hi(0, "TabLineFill", { bg = c.background })
end

return M
