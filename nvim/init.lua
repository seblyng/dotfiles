---------- INITIALIZE CONFIG ----------

-- Suppress these warnings until plugins migrate to the replacement APIs.
local deprecations = {
    "vim.F.npcall",
    "vim.uri_from_bufnr",
    "vim.uri_to_fname",
}

local deprecate = vim.deprecate
---@diagnostic disable-next-line: duplicate-set-field
vim.deprecate = function(name, ...)
    if vim.list_contains(deprecations, name) then
        return nil
    end
    return deprecate(name, ...)
end

vim.loader.enable()

require("vim._core.ui2").enable({})

P = function(v)
    vim.print(v)
end

vim.diagnostic.config({
    virtual_text = { spacing = 4, prefix = "●" },
    float = { source = "if_many" },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "●",
            [vim.diagnostic.severity.WARN] = "●",
            [vim.diagnostic.severity.INFO] = "●",
            [vim.diagnostic.severity.HINT] = "●",
        },
        numhl = {
            [vim.diagnostic.severity.ERROR] = "DiagnosticSignError",
            [vim.diagnostic.severity.WARN] = "DiagnosticSignWarn",
            [vim.diagnostic.severity.INFO] = "DiagnosticSignInfo",
            [vim.diagnostic.severity.HINT] = "DiagnosticSignHint",
        },
    },
})

require("seblyng.options")
require("seblyng.keymaps")
require("seblyng.pack")
require("seblyng.autocmds")
require("seblyng.statusline")
require("seblyng.tabline")

require("seblyng.utils").source(vim.fs.joinpath(vim.fn.stdpath("config"), "lua", "seblyng", "local"))
