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
        VertSplit                       = { fg = colors.grays[9] },
        WinSeparator                    = { fg = colors.grays[9] },
        WinBar                          = { fg = colors.golds[6] },
        WinBarNC                        = { fg = colors.grays[11] },
        TabLine                         = { bg = colors.grays[3] },
        TabLineSel                      = { fg = colors.grays[14], bg = colors.lavandas[2] },
        StatusLine                      = { fg = colors.grays[14], bg = colors.grays[3] },
        StatusLineNC                    = { fg = colors.grays[14], bg = colors.grays[2] },

        -- Floating windows
        NormalFloat                     = { bg = colors.grays[2] },
        FloatBorder                     = { fg = colors.lavandas[4], bg = colors.grays[2] },
        Title                           = { fg = colors.lavandas[7], bold = true },

        -- Telescope
        TelescopeNormal                 = { bg = colors.grays[2] },
        TelescopeBorder                 = { fg = colors.lavandas[4], bg = colors.grays[2] },
        TelescopeTitle                  = { fg = colors.lavandas[7], bold = true },

        -- Menu
        Pmenu                           = { fg = colors.grays[15], bg = colors.grays[4] },
        PmenuSel                        = { fg = colors.lavandas[7], bg = colors.grays[2], bold = true },
        PmenuThumb                      = { bg = colors.grays[9] },
        WildMenu                        = { fg = colors.grays[14], bg = colors.grays[5] },

        -- Searching and highlighting
        Search                          = { fg = colors.grays[2], bg = colors.golds[6] },
        Substitute                      = { fg = colors.grays[2], bg = colors.ciruelas[6] },
        CurSearch                       = { fg = colors.grays[2], bg = colors.lavandas[7], bold = true },
        MatchParen                      = { fg = colors.golds[8], bold = true },
        QuickFixLine                    = { fg = colors.golds[6] },
        Debug                           = { fg = colors.ciruelas[5] },

        -- Hidden characters
        Conceal                         = { fg = colors.grays[8], bold = true },
        EndOfBuffer                     = { fg = colors.grays[13], bold = true },
        Whitespace                      = { fg = colors.grays[6] },

        -- Files and directories
        Directory                       = { fg = colors.olivas[5] },

        -- Diffs and Git
        DiffAdd                         = { fg = colors.olivas[6], bg = colors.grays[4] },
        DiffChange                      = { fg = colors.golds[6], bg = colors.grays[4] },
        DiffDelete                      = { fg = colors.ciruelas[5], bg = colors.grays[4] },
        DiffText                        = { fg = colors.lavandas[5], bg = colors.grays[4] },

        -- Folding
        Folded                          = { fg = colors.lavandas[4], bg = colors.grays[4] },
        FoldedColumn                    = { fg = colors.lavandas[4], bg = colors.grays[4] },

        -- Messages
        ModeMsg                         = { fg = colors.lavandas[7] },
        MoreMsg                         = { fg = colors.lavandas[7] },
        Question                        = { fg = colors.golds[7] },
        WarningMsg                      = { fg = colors.golds[7] },
        ErrorMsg                        = { fg = colors.ciruelas[6] },
        Error                           = { fg = colors.ciruelas[6] },

        -- Spelling
        SpellBad                        = { underline = true },
        SpellCap                        = { underline = true },
        SpellLocal                      = { underline = true },
        SpellRare                       = { underline = true },

        -- Modes
        Normal                          = { fg = colors.grays[15], bg = colors.grays[3] },
        Visual                          = { bg = colors.grays[4] },
        VisualNOS                       = { bg = colors.grays[4] },

        -- Diagnostics
        DiagnosticError                 = { fg = colors.ciruelas[6] },
        DiagnosticWarn                  = { fg = colors.golds[6] },
        DiagnosticInfo                  = { fg = colors.olivas[6] },
        DiagnosticHint                  = { fg = colors.lavandas[5] },
        DiagnosticOk                    = { fg = colors.olivas[6] },

        -- Main Highlights
        Comment                         = { fg = colors.grays[8], italic = true },
        Constant                        = { fg = colors.lavandas[6], bold = true },
        String                          = { fg = colors.golds[7], italic = true },
        Special                         = { fg = colors.olivas[5], italic = true },
        SpecialChar                     = { fg = colors.golds[5] },
        ["@string.special"]             = { fg = colors.golds[5] },
        ["@string.escape"]              = { fg = colors.golds[5] },
        ["@character.special"]          = { fg = colors.golds[5] },

        Number                          = { fg = colors.golds[7] },
        Float                           = { fg = colors.golds[7] },
        Boolean                         = { fg = colors.golds[6], bold = true },

        Delimeter                       = { fg = colors.lavandas[5] },
        ["@punctuation"]                = { fg = colors.lavandas[5] },
        ["@punctuation.special.python"] = { fg = colors.golds[5] },

        Operator                        = { fg = colors.lavandas[5] },

        Identifier                      = { fg = colors.grays[14] },
        ["@variable"]                   = { fg = colors.grays[14] },
        ["@variable.member"]            = { fg = colors.grays[12] },
        ["@variable.builtin"]           = { fg = colors.grays[10], italic = true },
        ["@variable.parameter"]         = { fg = colors.grays[10] },

        Function                        = { fg = colors.lavandas[5] },
        ["@function.builtin"]           = { fg = colors.lavandas[5] },

        Statement                       = { fg = colors.lavandas[5], italic = true },
        Keyword                         = { fg = colors.lavandas[6], italic = true, bold = true },

        PreProc                         = { fg = colors.golds[5] },
        ["@keyword.import"]             = { fg = colors.golds[6], bold = true },
        ["@keyword.return"]             = { fg = colors.ciruelas[5], bold = true, italic = true },

        ["@module.python"]              = { fg = colors.grays[11] },

        Exception                       = { fg = colors.ciruelas[6], bold = true },
        ["@keyword.exception"]          = { fg = colors.ciruelas[6], bold = true },

        Type                            = { fg = colors.olivas[5] },
        ["@type.builtin"]               = { fg = colors.olivas[6] },
        ["@type.builtin.python"]        = {},
        ["@constructor"]                = { fg = colors.olivas[6], bold = true },
        ["@constructor.lua"]            = { fg = colors.lavandas[5] },

        Underlined                      = { fg = colors.lavandas[6], underline = true },
        Tag                             = { fg = colors.lavandas[5] },

        -- Markdown and markup
        ["@markup.link"]                = { fg = colors.lavandas[6], underline = true },
        pandocStrong                    = { fg = colors.golds[7], bold = true },
        ["@markup.strong"]              = { fg = colors.golds[7], bold = true },
        pandocEmphasis                  = { italic = true },
        ["@markup.italic"]              = { italic = true },
        pandocStrongInEmphasis          = { fg = colors.golds[7], bold = true, italic = true },
        ["@markup.strikethrough"]       = { strikethrough = true },
        ["@markup.underline"]            = { underline = true },

        ["@markup.heading.1"]           = { fg = colors.lavandas[7], bold = true },
        ["@markup.heading.2"]           = { fg = colors.golds[7], bold = true },
        ["@markup.heading.3"]           = { fg = colors.ciruelas[5], bold = true },
        ["@markup.heading.4"]           = { fg = colors.grays[12], bold = true },
        ["@markup.heading.5"]           = { fg = colors.grays[12], bold = true },
        ["@markup.heading.6"]           = { fg = colors.grays[12], bold = true },

        ["@markup.list.markdown"]       = { fg = colors.golds[6] },
        markdownCode                    = { fg = colors.olivas[6] },
        markdownCodeBlock               = { fg = colors.olivas[6] },
        ["@label.markdown"]             = { fg = colors.lavandas[6], bold = true, italic = true },
        ["@markup.raw.block"]           = { fg = colors.grays[5] },
        ["@markup.raw.markdown_inline"] = { fg = colors.lavandas[5] },

        -- Mini
        MiniNotifyNormal                = { bg = colors.casi_negro },
        MiniNotifyBorder                = { fg = colors.grays[6], bg = colors.casi_negro },

        MiniHipatternsFixme             = { fg = colors.grays[1], bg = colors.ciruelas[4], bold = true },
        MiniHipatternsHack              = { fg = colors.grays[1], bg = colors.golds[5], bold = true },
        MiniHipatternsTodo              = { fg = colors.grays[1], bg = colors.lavandas[5], bold = true },
        MiniHipatternsNote              = { fg = colors.grays[1], bg = colors.olivas[5], bold = true },

        -- Tabline
        MiniTablineVisible              = { fg = colors.grays[11], bg = colors.grays[2] },
        MiniTablineTabpagesection       = { fg = colors.grays[2], bg = colors.grays[10] },
        MiniTablineModifiedVisible      = { fg = colors.ciruelas[5], bg = colors.grays[2], italic = true },
        MiniTablineModifiedHidden       = { fg = colors.ciruelas[5], bg = colors.grays[2], bold = true },
        MiniTablineModifiedCurrent      = { fg = colors.grays[2], bg = colors.ciruelas[5], bold = true },
        MiniTablineHidden               = { fg = colors.grays[10], bg = colors.grays[1] },
        MiniTablineCurrent              = { fg = colors.grays[2], bg = colors.grays[10], bold = true },

        -- Statusline
        MiniStatuslineModeNormal        = { fg = colors.grays[2], bg = colors.grays[11], bold = true },
        MiniStatuslineModeVisual        = { fg = colors.grays[2], bg = colors.lavandas[5], bold = true },
        MiniStatuslineModeInsert        = { fg = colors.grays[2], bg = colors.olivas[5], bold = true },
        MiniStatuslineModeReplace       = { fg = colors.grays[2], bg = colors.ciruelas[5], bold = true },
        MiniStatuslineModeCommand       = { fg = colors.grays[2], bg = colors.golds[5], bold = true },
        MiniStatuslineModeOther         = { fg = colors.grays[2], bg = colors.golds[6], bold = true },

        -- Indent
        MiniIndentscopeSymbol           = { fg = colors.lavandas[5] },

        -- Gitsigns
        GitSignsChange                  = { fg = colors.golds[5] },
        GitSignsChangedelete            = { fg = colors.golds[5] },
        GitSignsChangeNr                = { fg = colors.golds[5] },
        GitSignsChangeCul               = { fg = colors.golds[5] },

        GitSignsAdd                     = { fg = colors.olivas[5] },
        GitSignsUntracked               = { fg = colors.olivas[5] },
        GitSignsAddNr                   = { fg = colors.olivas[5] },

        GitSignsDelete                  = { fg = colors.ciruelas[5] },
        GitSignsTopdelete               = { fg = colors.ciruelas[5] },
        GitSignsDeleteNr                = { fg = colors.ciruelas[5] },
        GitSignsDeleteCul               = { fg = colors.ciruelas[5] },
    }
end

return EME
