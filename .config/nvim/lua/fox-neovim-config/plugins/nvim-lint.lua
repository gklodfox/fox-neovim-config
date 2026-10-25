local M = { "mfussenegger/nvim-lint" }

M.event = { "BufReadPost", "BufWritePost", "InsertLeave" }

function M.opts()
    return {
        linters_by_ft = {
            lua = { "luacheck" },
            markdown = { "markdownlint" },
            c = { "cpplint" },
            cpp = { "cpplint" },
            make = { "checkmake" },
            cmake = { "cmakelint" },
            yaml = { "yamllint" },
            dockerfile = { "hadolint" },
            vim = { "vint" },
            json = { "jsonlint" },
            html = { "htmlhint" },
            python = { "mypy" },
        },
    }
end

function M.config(_, opts)
    local lint = require("lint")
    lint.linters_by_ft = opts.linters_by_ft

    -- luacheck reads stdin, so it can't discover `.luacheckrc` from the
    -- linted file's path -- point it at ours explicitly, regardless of cwd.
    lint.linters.luacheck.args = {
        "--formatter", "plain",
        "--codes",
        "--ranges",
        "--config", vim.fs.joinpath(vim.fn.stdpath("config"), ".luacheckrc"),
        "-",
    }

    local lint_augroup = vim.api.nvim_create_augroup("nvim_lint", { clear = true })
    vim.api.nvim_create_autocmd({ "BufWritePost", "InsertLeave" }, {
        group = lint_augroup,
        callback = function()
            lint.try_lint()

            -- actionlint only makes sense for GitHub Actions workflow files,
            -- not every yaml file, so it's triggered separately by path
            if vim.fn.expand("%:p"):match("%.github/workflows/.*%.ya?ml$") then
                lint.try_lint("actionlint")
            end
        end,
    })

    vim.keymap.set("n", "<leader>ll", function() lint.try_lint() end,
        { desc = "Trigger linting for current file" })
end

return M
