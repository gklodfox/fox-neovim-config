--- @type LazyPluginSpec
local M = { 'folke/lazydev.nvim' }

M.opts = {
    library = {
        -- loaded unconditionally (not word-triggered): word-triggered libraries
        -- only get added to the LSP workspace *after* the first diagnostics
        -- pass already ran, and lua_ls doesn't reliably re-diagnose already
        -- open buffers afterwards, so `Snacks` kept showing as undefined.
        "snacks.nvim",
    },
}

return M
