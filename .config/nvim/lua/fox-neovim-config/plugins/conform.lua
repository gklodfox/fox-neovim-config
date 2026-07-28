local M = {"stevearc/conform.nvim"}
M.cmd = { "ConformInfo" }
M.keys = {
    {
        "<leader>F",
        function()
            require("conform").format({ async = true, lsp_format = "fallback" })
        end,
        mode = "",
        desc = "[F]ormat buffer",
    },
}
-- Note: gersemi (cmake), autopep8 (python) and tex-fmt (tex) are installed via
-- mason (see mason.lua) but intentionally left out of formatters_by_ft below
-- since they duplicate another installed formatter for the same filetype
-- (cmake_format, yapf, latexindent respectively) and running both would just
-- reformat the file twice for no benefit.
M.opts = {
    formatters_by_ft = {
        lua = { "lua-format" },
        sh = { "beautysh" },
        markdown = { "cbfmt", "mdformat" },
        c = { "clang-format" },
        cpp = { "clang-format" },
        cmake = { "cmake_format" },
        python = { "autoflake", "isort", "yapf" },
        yaml = { "yamlfmt" },
        json = { "fixjson" },
        tex = { "latexindent" },
        bib = { "bibtex-tidy" },
        html = { "htmlbeautifier" },
        -- NOTE: pyproject-fmt is meant for pyproject.toml specifically, but
        -- mason-conform's auto-install scanner (mason-conform/auto_install.lua)
        -- only supports plain-list formatters_by_ft entries, not per-buffer
        -- functions, so this can't be scoped to just that filename here. It
        -- will be attempted on any .toml file; conform just no-ops/notifies
        -- if pyproject-fmt errors out on an unrelated toml file.
        toml = { "pyproject-fmt" },
    },
}

return M

