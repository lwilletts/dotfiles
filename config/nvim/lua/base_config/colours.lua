vim.opt.background = 'dark'
vim.opt.termguicolors = true

local c = {
    bg      = '#1C1C1C',
    fg      = '#D9EAE2',
    grey    = '#605A52',
    red     = '#CA3448',
    green   = '#60C8B1',
    yellow  = '#C8C660',
    blue    = '#8BC3E4',
    magenta = '#B8A0C0',
    sage    = '#9FB9A8',
    surface = '#2A2A2A',
}

local groups = {
    -- editor
    Normal       = { fg = c.fg, bg = c.bg },
    NormalFloat  = { fg = c.fg, bg = c.surface },
    FloatBorder  = { fg = c.grey, bg = c.surface },
    FloatTitle   = { fg = c.blue, bg = c.surface, bold = true },
    Visual       = { fg = c.bg, bg = c.fg },
    Cursor       = { fg = c.bg, bg = c.fg },
    CursorLine   = { bg = c.surface },
    CursorColumn = { bg = c.surface },
    ColorColumn  = { bg = c.surface },
    LineNr       = { fg = c.grey },
    CursorLineNr = { fg = c.yellow },
    SignColumn   = { fg = c.grey },
    FoldColumn   = { fg = c.grey },
    Folded       = { fg = c.sage, bg = c.surface },
    NonText      = { fg = c.grey },
    Conceal      = { fg = c.grey },
    WinSeparator = { fg = c.grey },
    StatusLine   = { fg = c.fg, bg = c.surface },
    StatusLineNC = { fg = c.sage, bg = c.surface },
    TabLine      = { fg = c.sage, bg = c.surface },
    TabLineSel   = { fg = c.fg, bg = c.bg, bold = true },
    WinBar       = { fg = c.fg, bold = true },
    WinBarNC     = { fg = c.sage },
    Directory    = { fg = c.blue },
    Title        = { fg = c.blue, bold = true },

    -- search and matching
    Search     = { fg = c.bg, bg = c.yellow },
    CurSearch  = { fg = c.bg, bg = c.green },
    MatchParen = { fg = c.yellow, bold = true, underline = true },
    QuickFixLine = { fg = c.yellow },

    -- completion menu
    Pmenu         = { fg = c.fg, bg = c.surface },
    PmenuSel      = { fg = c.bg, bg = c.blue },
    PmenuMatch    = { fg = c.yellow, bg = c.surface, bold = true },
    PmenuMatchSel = { fg = c.bg, bg = c.blue, bold = true },
    PmenuThumb    = { bg = c.grey },

    -- messages
    ErrorMsg   = { fg = c.red },
    WarningMsg = { fg = c.yellow },
    ModeMsg    = { fg = c.green },
    MoreMsg    = { fg = c.blue },
    Question   = { fg = c.blue },
    OkMsg      = { fg = c.green },

    -- syntax, which treesitter and LSP groups link to
    Comment     = { fg = c.sage },
    String      = { fg = c.green },
    Constant    = { fg = c.yellow },
    Identifier  = { fg = c.fg },
    Function    = { fg = c.blue },
    Statement   = { fg = c.magenta },
    PreProc     = { fg = c.magenta },
    Type        = { fg = c.blue },
    Special     = { fg = c.yellow },
    Operator    = { fg = c.fg },
    Delimiter   = { fg = c.fg },
    Error       = { fg = c.fg, bg = c.red },
    Todo        = { fg = c.yellow, bold = true },
    ['@variable'] = { fg = c.fg },

    -- markdown treats any [ ] as a link, so colour them instead of underlining
    ['@markup.link.markdown_inline']       = { link = 'Special' },
    ['@markup.link.label.markdown_inline'] = { link = 'Special' },

    -- diffs
    Added      = { fg = c.green },
    Changed    = { fg = c.blue },
    Removed    = { fg = c.red },
    DiffAdd    = { fg = c.green, bg = c.surface },
    DiffChange = { fg = c.blue, bg = c.surface },
    DiffDelete = { fg = c.red, bg = c.surface },
    DiffText   = { fg = c.bg, bg = c.blue },

    -- diagnostics
    DiagnosticError = { fg = c.red },
    DiagnosticWarn  = { fg = c.yellow },
    DiagnosticInfo  = { fg = c.blue },
    DiagnosticHint  = { fg = c.sage },
    DiagnosticOk    = { fg = c.green },
    DiagnosticDeprecated     = { sp = c.red, strikethrough = true },
    DiagnosticUnderlineError = { sp = c.red, underline = true },
    DiagnosticUnderlineWarn  = { sp = c.yellow, underline = true },
    DiagnosticUnderlineInfo  = { sp = c.blue, underline = true },
    DiagnosticUnderlineHint  = { sp = c.sage, underline = true },
    DiagnosticUnderlineOk    = { sp = c.green, underline = true },

    -- spelling
    SpellBad   = { sp = c.red, undercurl = true },
    SpellCap   = { sp = c.yellow, undercurl = true },
    SpellLocal = { sp = c.green, undercurl = true },
    SpellRare  = { sp = c.magenta, undercurl = true },
}

for name, opts in pairs(groups) do
    vim.api.nvim_set_hl(0, name, opts)
end

-- :terminal colours
local terminal = { c.grey, c.red, c.green, c.yellow, c.blue, c.magenta, c.sage, c.fg }
for i, colour in ipairs(terminal) do
    vim.g['terminal_color_' .. (i - 1)] = colour
    vim.g['terminal_color_' .. (i + 7)] = colour
end
