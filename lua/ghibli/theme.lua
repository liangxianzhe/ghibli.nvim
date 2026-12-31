local util = require("ghibli.util")

local M = {}

-- Build all highlight groups from the Ghibli palette:
--   Text (5):   top, high, normal, low, bottom
--   UI (3):     background, surface, accent
--   Status (3): info, warn, error
--
-- The idea is to keep code calm and only make function calls, returns,
-- and strings stand out.
function M.build(c, options)
  local bg = options.transparent and "NONE" or c.background
  local nontext = util.blend(c.bottom, c.background, 0.5)
  local surface_dim = util.blend(c.surface, c.background, 0.6)

  local function tint(color)
    if options.transparent then
      return "NONE"
    end
    return util.blend(color, c.background, 0.9)
  end

  return {
    -- Syntax
    Comment    = { fg = c.bottom },
    Constant   = { fg = c.low },
    String     = { fg = c.high },
    Character  = { link = "String" },
    Identifier = { fg = c.normal },
    Function   = { fg = c.top },
    Statement  = { link = "Constant" },
    Operator   = { link = "Statement" },
    PreProc    = { link = "Constant" },
    Type       = { link = "Constant" },
    Structure  = { link = "Identifier" },
    Special    = { link = "String" },
    Tag        = { link = "Function" },
    Delimiter  = { link = "Constant" },
    Debug      = { link = "Constant" },
    Underlined = { underline = true },
    Ignore     = {},
    Error      = { bg = c.error, fg = c.background, nocombine = true },
    Todo       = { bg = c.warn, fg = c.background, nocombine = true },

    -- Editor UI
    Normal       = { fg = c.normal, bg = bg },
    NormalNC     = { link = "Normal" },
    NormalFloat  = { link = "Normal" },
    FloatBorder  = { fg = c.bottom, bg = bg },
    FloatTitle   = { fg = c.top, bg = bg, bold = true },
    FloatFooter  = { fg = c.bottom, bg = bg },
    WinSeparator = { link = "NonText" },

    -- Cursor & matching
    Cursor       = { fg = c.background, bg = c.normal },
    lCursor      = { link = "Cursor" },
    CursorIM     = { link = "Cursor" },
    TermCursor   = { link = "Cursor" },
    CursorColumn = { bg = surface_dim },
    CursorLine   = { link = "CursorColumn" },
    MatchParen   = { fg = c.accent, bold = true },

    -- Special characters
    NonText     = { fg = nontext },
    Whitespace  = { link = "NonText" },
    SpecialKey  = { fg = c.accent },
    EndOfBuffer = { fg = options.transparent and nontext or c.background },
    Conceal     = { link = "Special" },

    -- Diff & VCS
    Added       = { fg = c.info },
    Changed     = { fg = c.warn },
    Removed     = { fg = c.error },
    DiffAdd     = { bg = c.surface, fg = c.info },
    DiffChange  = { bg = c.surface, fg = c.warn },
    DiffDelete  = { bg = c.surface, fg = c.error },
    DiffText    = { reverse = true },
    DiffTextAdd = { link = "DiffText" },
    diffAdded   = { link = "DiffAdd" },
    diffChanged = { link = "DiffChange" },
    diffRemoved = { link = "DiffDelete" },

    -- Search & selection
    Search     = { bg = util.blend(c.accent, c.background, 0.6) },
    CurSearch  = { bg = c.accent, fg = c.surface },
    IncSearch  = { link = "CurSearch" },
    Substitute = { link = "CurSearch" },
    Visual     = { link = "Search" },
    VisualNOS  = { link = "Search" },

    -- Spell
    SpellBad   = { sp = c.error, undercurl = true },
    SpellCap   = { sp = c.warn, undercurl = true },
    SpellLocal = { sp = c.info, undercurl = true },
    SpellRare  = { sp = c.warn, undercurl = true },

    -- Statusline, tabline, winbar
    StatusLine   = { fg = c.low, bg = c.surface },
    StatusLineNC = { fg = util.blend(c.low, c.background, 0.5), bg = surface_dim },
    TabLine      = { link = "StatusLine" },
    TabLineFill  = { link = "TabLine" },
    TabLineSel   = { link = "CurSearch" },
    WinBar       = { fg = c.low, bg = bg, bold = true },
    WinBarNC     = { fg = c.bottom, bg = bg },

    -- Messages & prompts
    ModeMsg    = { fg = c.normal, bold = true },
    MoreMsg    = { fg = c.high },
    OkMsg      = { fg = c.info },
    WarningMsg = { fg = c.warn },
    ErrorMsg   = { fg = c.error },
    Title      = { fg = c.top, bold = true },
    Question   = { fg = c.high },

    -- Gutter & columns
    SignColumn   = { bg = bg, fg = c.low },
    FoldColumn   = { link = "SignColumn" },
    LineNr       = { link = "NonText" },
    CursorLineNr = { fg = c.accent },
    ColorColumn  = { link = "CursorColumn" },

    -- Popup & completion menu
    Pmenu         = { link = "StatusLine" },
    PmenuSel      = { link = "CurSearch" },
    PmenuMatch    = { fg = c.top, bold = true },
    PmenuMatchSel = { bold = true },
    PmenuBorder   = { link = "FloatBorder" },
    PmenuSbar     = { bg = util.blend(c.normal, c.surface, 0.95) },
    PmenuThumb    = { bg = util.blend(c.normal, c.surface, 0.5) },
    ComplMatchIns = { fg = c.top },
    WildMenu      = { link = "CurSearch" },

    -- Misc UI
    Folded       = { fg = c.accent, bg = surface_dim },
    Directory    = { link = "Question" },
    QuickFixLine = { link = "Search" },

    -- Diagnostics
    DiagnosticError            = { fg = c.error },
    DiagnosticWarn             = { fg = c.warn },
    DiagnosticInfo             = { fg = c.info },
    DiagnosticHint             = { fg = c.bottom },
    DiagnosticOk               = { fg = c.info },
    DiagnosticVirtualTextError = { fg = c.error, bg = tint(c.error) },
    DiagnosticVirtualTextWarn  = { fg = c.warn, bg = tint(c.warn) },
    DiagnosticVirtualTextInfo  = { fg = c.info, bg = tint(c.info) },
    DiagnosticVirtualTextHint  = { fg = c.bottom, bg = tint(c.bottom) },
    DiagnosticUnderlineError   = { sp = c.error, undercurl = true },
    DiagnosticUnderlineWarn    = { sp = c.warn, undercurl = true },
    DiagnosticUnderlineInfo    = { sp = c.info, undercurl = true },
    DiagnosticUnderlineHint    = { sp = c.bottom, undercurl = true },
    DiagnosticUnderlineOk      = { sp = c.info, undercurl = true },
    DiagnosticDeprecated       = { sp = c.bottom, strikethrough = true },
    DiagnosticUnnecessary      = { link = "Comment" },

    -- LSP & semantic tokens
    LspReferenceText            = { underline = true, sp = c.accent },
    LspReferenceRead            = { link = "LspReferenceText" },
    LspReferenceWrite           = { link = "LspReferenceText" },
    LspSignatureActiveParameter = { link = "CurSearch" },
    LspCodeLens                 = { link = "Comment" },
    LspCodeLensSeparator        = { link = "Comment" },
    LspInlayHint                = { link = "Comment" },
    -- Let treesitter/syntax handle TODOs inside comments.
    ["@lsp.type.comment"]             = {},
    ["@lsp.mod.readonly"]             = { link = "@constant" },
    ["@lsp.typemod.function.builtin"] = { link = "@function.builtin" },

    -- Treesitter
    ["@variable"]              = { link = "Identifier" },
    ["@variable.parameter"]    = { link = "Type" },
    ["@constructor"]           = { link = "Type" },
    ["@keyword.return"]        = { link = "Function" },
    ["@label.vimdoc"]          = { link = "String" },
    ["@markup.link.vimdoc"]    = { link = "String" },
    ["@string.special.vimdoc"] = { link = "Function" },
    ["@constant.proto"]        = { link = "Identifier" },
    ["@constant.bash"]         = { link = "Identifier" },
    ["@keyword.coroutine.go"]  = { link = "Function" },

    -- gitsigns.nvim
    GitSignsAdd          = { link = "Added" },
    GitSignsChange       = { link = "Changed" },
    GitSignsDelete       = { link = "Removed" },
    GitSignsAddInline    = { link = "DiffText" },
    GitSignsChangeInline = { link = "DiffText" },
    GitSignsDeleteInline = { link = "DiffText" },

    -- mini.nvim
    MiniPickBorder        = { link = "FloatBorder" },
    MiniPickHeader        = { link = "Title" },
    MiniPickMatchCurrent  = { link = "Visual" },
    MiniPickMatchMarked   = { link = "DiffAdd" },
    MiniPickMatchRanges   = { fg = c.top, bold = true },
    MiniPickPrompt        = { fg = c.top },
    MiniIndentscopeSymbol = { link = "CursorLineNr" },
    MiniIndentscopePrefix = { nocombine = true },
    MiniCursorword        = { link = "LspReferenceText" },
    MiniCursorwordCurrent = { link = "LspReferenceText" },

    -- which-key.nvim
    WhichKeyDesc = { link = "String" },
  }
end

function M.set_terminal(c)
  vim.g.terminal_color_0  = c.background
  vim.g.terminal_color_1  = c.error
  vim.g.terminal_color_2  = c.info
  vim.g.terminal_color_3  = c.warn
  vim.g.terminal_color_4  = c.top
  vim.g.terminal_color_5  = c.high
  vim.g.terminal_color_6  = c.accent
  vim.g.terminal_color_7  = c.low
  vim.g.terminal_color_8  = c.bottom
  vim.g.terminal_color_9  = c.error
  vim.g.terminal_color_10 = c.info
  vim.g.terminal_color_11 = c.warn
  vim.g.terminal_color_12 = c.top
  vim.g.terminal_color_13 = c.high
  vim.g.terminal_color_14 = c.accent
  vim.g.terminal_color_15 = c.normal
end

return M
