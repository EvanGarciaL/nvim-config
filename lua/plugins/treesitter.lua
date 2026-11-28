return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    -- Build command only runs on update/install
    build = ":TSUpdate",
    --Replaces default setup call in lazy
    config = function()
        local parsers = {
            "c",
            "cpp",
            "javascript",
            "json",
            "lua",
            "markdown",
            "markdown_inline",
            "python",
            "query",
            "tsx",
            "typescript",
            "vim",
            "vimdoc",
        }

        require("nvim-treesitter").install(parsers)

        --Calls vim.treesitter.start() with the current buffer and its filetype.
        --enabling treesitter parser for language if installed by nvim-treesitter (or already present in runtimepath
        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
            callback = function(ev)
                pcall(vim.treesitter.start, ev.buf)
            end,
        })
    end,
}
