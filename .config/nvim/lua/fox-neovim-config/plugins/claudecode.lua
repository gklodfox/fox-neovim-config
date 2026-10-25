local M = {'coder/claudecode.nvim'}

M.dependencies = {
    'folke/snacks.nvim'
}

function M.opts()
    return {
        terminal_cmd = vim.fn.expand("~/.local/bin/claude")
    }
end

M.config = true


return M
