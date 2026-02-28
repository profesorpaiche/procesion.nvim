local EME = {}

EME.setup = function()
    local groups = require("procesion.groups").setup()
    for group, setting in pairs(groups) do
        vim.api.nvim_set_hl(0, group, setting)
    end
end

return EME
