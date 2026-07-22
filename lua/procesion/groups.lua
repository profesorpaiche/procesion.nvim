local EME = {}
local colors = require("procesion.palette")

EME.setup = function()
    return {
        -- Editor
        Cursor                          = { fg = colors.grays[3], bg = colors.grays[14] },
        lCursor                         = { fg = colors.grays[3], bg = colors.grays[14] },
        CursorIM                        = { fg = colors.grays[3], bg = colors.grays[14] },
        CursorLine                      = { bg = colors.grays[1] },
        CursorColumn                    = { bg = colors.grays[1] },
        CursorLineNr                    = { fg = colors.golds[7], bg = colors.grays[1], bold = true },
        -- UI
        VertSplit                       = { fg = colors.grays[12] },
        WinSeparator                    = { fg = colors.grays[12] },
        WinBar                          = { fg = colors.crema }, -- TODO
        WinBarNC                        = { fg = colors.crema }, -- TODO
        TabLine                         = { bg = colors.grays[3] },
        TabLineSel                      = { fg = colors.grays[14], bg = colors.grays[3] },
        StatusLine                      = { fg = colors.grays[14], bg = colors.grays[3] },
        StatusLineNC                    = { fg = colors.grays[14], bg = colors.grays[2] },
        -- Floating windows
        NormalFloat                     = { bg = colors.grays[2] },
        FloatBorder                     = { fg = colors.grays[9], bg = colors.grays[2], },
        Title                           = { fg = colors.grays[16], bold = true },
        -- Telescope NOTE: Tied to Floating windows
        TelescopeNormal                 = { bg = colors.grays[2] }, -- NOTE: tied to `NormalFloat`
        TelescopeBorder                 = { fg = colors.grays[9], bg = colors.grays[2] }, -- NOTE: tied to `FloatBorder`
        TelescopeTitle                  = { fg = colors.grays[16], bold = true }, -- NOTE: tied to `Title`
        -- Menu
        Pmenu                           = { fg = colors.grays[15], bg = colors.grays[4] },
        PmenuSel                        = { bg = colors.grays[2], },
        PmenuThumb                      = { bg = colors.grays[12], },
        WildMenu                        = { fg = colors.grays[14], bg = colors.grays[5] },
        -- Searching and highlighting
        Search                          = { fg = colors.grays[2], bg = colors.roses[5] },
        Substitute                      = { fg = colors.grays[2], bg = colors.lavanda[6] },
        CurSearch                       = { fg = colors.grays[2], bg = colors.roses[6] },
        MatchParen                      = { fg = colors.aquas[1], bold = true },
        QuickFixLine                    = { fg = colors.golds[1], },
        Debug                           = { fg = colors.roses[1], },
        -- Hidden characters
        Conceal                         = { fg = colors.grays[12], bold = true },
        EndOfBuffer                     = { fg = colors.grays[13], bold = true },
        Whitespace                      = { fg = colors.grays[6], },
        -- Files and directories
        Directory                       = { fg = colors.aquas[3] },
        -- Diffs and Git
        DiffAdd                         = { fg = colors.aquas[4], bg = colors.esmeralda },
        DiffChange                      = { fg = colors.golds[6], bg = colors.oro },
        DiffDelete                      = { fg = colors.roses[2], bg = colors.guinda },
        DiffText                        = { fg = colors.lavandas[2], bg = colors.marino },
        -- Folding
        Folded                          = { fg = colors.lavandas[4], bg = colors.grays[4] },
        FoldedColumn                    = { fg = colors.lavandas[4], bg = colors.grays[4] },
        -- Messages
        ModeMsg                         = { fg = colors.lavandas[7] },
        MoreMsg                         = { fg = colors.lavandas[7] },
        Question                        = { fg = colors.golds[7] },
        WarningMsg                      = { fg = colors.roses[6] },
        ErrorMsg                        = { fg = colors.roses[4] },
        Error                           = { fg = colors.roses[4] },
        -- Spelling
        SpellBad                        = { underline = true },
        SpellCap                        = { underline = true },
        SpellLocal                      = { underline = true },
        SpellRare                       = { underline = true },
        -- Modes
        Normal                          = { fg = colors.grays[14], bg = colors.grays[3] },
        Visual                          = { bg = colors.grays[2] },
        VisualNOS                       = { bg = colors.grays[2] },
        -- Diagnostics
        DiagnosticError                 = { fg = colors.roses[2] },
        DiagnosticWarn                  = { fg = colors.golds[2] },
        DiagnosticInfo                  = { fg = colors.aquas[3] },
        DiagnosticHint                  = { fg = colors.lavandas[2] },
        DiagnosticOk                    = { fg = colors.lavandas[2] },
        -- Main Highlights
        Comment                         = { fg = colors.grays[7], italic = true },
        Constant                        = { fg = colors.roses[5], bold = true },
        String                          = { fg = colors.golds[7], italic = true },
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
