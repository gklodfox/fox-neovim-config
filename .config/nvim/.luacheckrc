std = "lua51"

globals = {
    "vim",
}

read_globals = {
    "Snacks",
    "MiniIcons",
    "dd",
    "bt",
}

-- plugin configs commonly exceed the default line length and use unused
-- `self`/callback arguments (lazy.nvim's `M.config(_, opts)` convention, etc.)
self = false
max_line_length = false

exclude_files = {
    "lua/fox-neovim-config/plugins/_disabled/*",
}
