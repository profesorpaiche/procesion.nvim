local EME = {}
local colors = require("procesion.palette")

EME.setup = function()
    return {
        -- Editor
        Cursor                          = { fg = colors.grises[2], bg = colors.grises[11] },
        lCursor                         = { fg = colors.grises[2], bg = colors.grises[11] },
        CursorIM                        = { fg = colors.grises[2], bg = colors.grises[11] },
        CursorLine                      = { bg = colors.grises[1] },
        CursorColumn                    = { bg = colors.grises[1] },
        CursorLineNr                    = { fg = colors.crema, bg = colors.grises[1], bold = true },
        -- UI
        VertSplit                       = { fg = colors.grises[9] },
        WinSeparator                    = { fg = colors.grises[9] },
        WinBar                          = { fg = colors.crema },
        WinBarNC                        = { fg = colors.crema },
        TabLine                         = { bg = colors.grises[2] },
        TabLineSel                      = { fg = colors.grises[11], bg = colors.grises[3] },
        StatusLine                      = { fg = colors.grises[11], bg = colors.grises[3] },
        StatusLineNC                    = { fg = colors.grises[11], bg = colors.grises[2] },
        -- Floating windows
        NormalFloat                     = { bg = colors.casi_negro },
        FloatBorder                     = { fg = colors.grises[6], bg = colors.casi_negro, },
        Title                           = { fg = colors.grises[12], bold = true },
        -- Telescope NOTE: Tied to Floating windows
        TelescopeNormal                 = { bg = colors.casi_negro }, -- NOTE: tied to `NormalFloat`
        TelescopeBorder                 = { fg = colors.grises[6], bg = colors.casi_negro }, -- NOTE: tied to `FloatBorder`
        TelescopeTitle                  = { fg = colors.grises[12], bold = true }, -- NOTE: tied to `Title`
        -- Menu
        Pmenu                           = { fg = colors.grises[11], bg = colors.grises[3] },
        PmenuSel                        = { bg = colors.grises[1], },
        PmenuThumb                      = { bg = colors.grises[7], },
        WildMenu                        = { fg = colors.grises[11], bg = colors.grises[3] },
        -- Searching and highlighting
        Search                          = { fg = colors.grises[1], bg = colors.fucsia },
        Substitute                      = { fg = colors.grises[2], bg = colors.morado },
        CurSearch                       = { fg = colors.grises[2], bg = colors.crema },
        MatchParen                      = { fg = colors.verde, bold = true },
        QuickFixLine                    = { fg = colors.madera, },
        Debug                           = { fg = colors.fucsia, },
        -- Hidden characters
        Conceal                         = { fg = colors.grises[9], bold = true },
        EndOfBuffer                     = { fg = colors.grises[9], bold = true },
        Whitespace                      = { fg = colors.grises[5], },
        -- Files and directories
        Directory                       = { fg = colors.azul },
        -- Diffs and Git
        DiffAdd                         = { fg = colors.verde, bg = colors.esmeralda },
        DiffChange                      = { fg = colors.lima, bg = colors.oro },
        DiffDelete                      = { fg = colors.fucsia, bg = colors.guinda },
        DiffText                        = { fg = colors.azul, bg = colors.marino },
        -- Folding
        Folded                          = { fg = colors.lavanda, bg = colors.grises[3] },
        FoldedColumn                    = { fg = colors.lavanda, bg = colors.grises[3] },
        -- Messages
        ModeMsg                         = { fg = colors.azul },
        MoreMsg                         = { fg = colors.lima },
        Question                        = { fg = colors.lima },
        WarningMsg                      = { fg = colors.madera },
        ErrorMsg                        = { fg = colors.escarlata },
        Error                           = { fg = colors.grises[12], bg = colors.rojo },
        -- Spelling
        SpellBad                        = { underline = true },
        SpellCap                        = { underline = true },
        SpellLocal                      = { underline = true },
        SpellRare                       = { underline = true },
        -- Modes
        Normal                          = { fg = colors.grises[11], bg = colors.grises[2] },
        Visual                          = { bg = colors.grises[3] },
        VisualNOS                       = { bg = colors.grises[3] },
        -- Diagnostics
        DiagnosticError                 = { fg = colors.rojo },
        DiagnosticWarn                  = { fg = colors.madera },
        DiagnosticInfo                  = { fg = colors.azul },
        DiagnosticHint                  = { fg = colors.morado },
        DiagnosticOk                    = { fg = colors.aqua },
        -- Main Highlights
        Comment                         = { fg = colors.grises[6], italic = true },
        Constant                        = { fg = colors.aqua },
        String                          = { fg = colors.crema, italic = true },
        Special                         = { fg = colors.verde, italic = true },
        SpecialChar                     = { fg = colors.madera },
        ["@string.special"]             = { fg = colors.madera },
        ["@string.escape"]              = { fg = colors.madera },
        ["@character.special"]          = { fg = colors.madera },
        Number                          = { fg = colors.crema },
        Float                           = { fg = colors.crema },
        Boolean                         = { fg = colors.lima, bold = true },
        Delimeter                       = { fg = colors.lavanda },
        ["@punctuation"]                = { fg = colors.lavanda },
        ["@punctuation.special.python"] = { fg = colors.madera },
        Operator                        = { fg = colors.lavanda },
        Identifier                      = { fg = colors.grises[11] },
        ["@variable"]                   = { fg = colors.grises[11] },
        ["@variable.member"]            = { fg = colors.grises[10] },
        ["@variable.builtin"]           = { fg = colors.grises[10], italic = true },
        ["@variable.parameter"]         = { fg = colors.grises[10] },
        Function                        = { fg = colors.morado },
        ["@function.builtin"]           = { fg = colors.morado },
        Statement                       = { fg = colors.morado, italic = true },
        Keyword                         = { fg = colors.lavanda, italic = true, bold = true },
        PreProc                         = { fg = colors.azul },
        ["@keyword.import"]             = { fg = colors.rosa, bold = true },
        ["@keyword.return"]             = { fg = colors.fucsia, bold = true, italic = true, },
        ["@module.python"]              = { fg = colors.grises[11] },
        Exception                       = { fg = colors.escarlata, bold = true },
        ["@keyword.exception"]          = { fg = colors.escarlata, bold = true },
        Type                            = { fg = colors.azul },
        ["@type.builtin"]               = { fg = colors.aqua },
        ["@type.builtin.python"]        = { },
        ["@constructor"]                = { fg = colors.azul, bold = true },
        ["@constructor.lua"]            = { fg = colors.lavanda },
        Underlined                      = { fg = colors.aqua, underline = true },
        Tag                             = { fg = colors.lavanda },
        -- Markdown and markup
        ["@markup.link"]                = { fg = colors.aqua, underline = true }, -- NOTE: linked to Underlined
        ["@markup.strong"]              = { fg = colors.crema, bold = true },
        -- ["@markup.strong"]              = { fg = colors.grises[12], bold = true },
        ["@markup.italic"]              = { italic = true },
        ["@markup.strikethrough"]       = { strikethrough = true },
        ["@markup.underline"]           = { underline = true },
        ["@markup.heading.1"]           = { fg = colors.fucsia, bold = true },
        ["@markup.heading.2"]           = { fg = colors.lavanda, bold = true },
        ["@markup.heading.3"]           = { fg = colors.azul, bold = true },
        ["@markup.heading.4"]           = { fg = colors.grises[12], bold = true },
        ["@markup.heading.5"]           = { fg = colors.grises[12], bold = true },
        ["@markup.heading.6"]           = { fg = colors.grises[12], bold = true },
        ["@markup.list.markdown"]       = { fg = colors.rosa },
        markdownCode                    = { fg = colors.azul },
        markdownCodeBlock               = { fg = colors.azul },
        ["@label.markdown"]             = { fg = colors.lavanda, bold = true, italic = true },
        ["@markup.raw.block"]           = { fg = colors.grises[5] },
        ["@markup.raw.markdown_inline"] = { fg = colors.lavanda },
        -- Highlights related to plugins
        -- Mini
        -- Notifications
        MiniNotifyNormal                = { bg = colors.casi_negro }, -- NOTE: Tied to `NormalFloat`
        MiniNotifyBorder                = { fg = colors.grises[6], bg = colors.casi_negro }, -- NOTE: Tied to `FloatBorder`
        -- Highlight patterns
        MiniHipatternsFixme             = { fg = colors.grises[1], bg = colors.rojo, bold = true },
        MiniHipatternsHack              = { fg = colors.grises[1], bg = colors.madera, bold = true },
        MiniHipatternsTodo              = { fg = colors.grises[1], bg = colors.azul, bold = true },
        MiniHipatternsNote              = { fg = colors.grises[1], bg = colors.morado, bold = true },
        -- Tabline
        MiniTablineVisible              = { fg = colors.grises[11], bg = colors.grises[2] },
        MiniTablineTabpagesection       = { fg = colors.grises[2], bg = colors.grises[10] },
        MiniTablineModifiedVisible      = { fg = colors.fucsia, bg = colors.grises[2], italic = true },
        MiniTablineModifiedHidden       = { fg = colors.fucsia, bg = colors.grises[2], bold = true },
        MiniTablineModifiedCurrent      = { fg = colors.grises[2], bg = colors.fucsia, bold = true },
        MiniTablineHidden               = { fg = colors.grises[10], bg = colors.grises[1] },
        MiniTablineCurrent              = { fg = colors.grises[2], bg = colors.grises[10], bold = true },
        -- Statusline
        MiniStatuslineModeNormal        = { fg = colors.grises[2], bg = colors.grises[11], bold = true },
        MiniStatuslineModeVisual        = { fg = colors.grises[2], bg = colors.morado, bold = true },
        MiniStatuslineModeInsert        = { fg = colors.grises[2], bg = colors.aqua, bold = true },
        MiniStatuslineModeReplace       = { fg = colors.grises[2], bg = colors.fucsia, bold = true },
        MiniStatuslineModeCommand       = { fg = colors.grises[2], bg = colors.azul, bold = true },
        MiniStatuslineModeOther         = { fg = colors.grises[2], bg = colors.madera, bold = true },
        -- Indent
        MiniIndentscopeSymbol           = { fg = colors.lavanda },
        -- Gitsigns
        GitSignsChange                  = { fg = colors.lima },
        GitSignsChangedelete            = { fg = colors.lima },
        GitSignsChangeNr                = { fg = colors.lima },
        GitSignsChangeCul               = { fg = colors.lima },
        GitSignsAdd                     = { fg = colors.aqua, },
        GitSignsUntracked               = { fg = colors.aqua, },
        GitSignsAddNr                   = { fg = colors.aqua, },
        GitSignsDelete                  = { fg = colors.rojo, },
        GitSignsTopdelete               = { fg = colors.rojo, },
        GitSignsDeleteNr                = { fg = colors.rojo, },
        GitSignsDeleteCul               = { fg = colors.rojo, },
    }
end

return EME
