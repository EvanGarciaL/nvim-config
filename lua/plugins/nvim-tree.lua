return {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = { "NvimTreeToggle", "NvimTreeFocus" },
    keys = {
        { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Toggle file tree" },
    },
    init = function()
        -- Disable netrw so nvim-tree handles directory buffers cleanly
        vim.g.loaded_netrw = 1
        vim.g.loaded_netrwPlugin = 1
    end,
    opts = {
        view = {
            width = 30,
            number = true,
            relativenumber = true,
        },
        renderer = {
            indent_markers = {
                enable = true,
                icons = {
                    item = "├",
                },
            },
        },
        actions = {
            change_dir = {
                enable = true,
                global = true,
            },
        },
        update_focused_file = {
            enable = true,
            update_root = {
                enable = true,
            }
        },
        on_attach = function(bufnr)
            local api = require("nvim-tree.api")

            -- Utility function to set options on keymap call
            local function opts(desc)
                return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
            end

            -- Changes working directory without using nvim-tree's api
            local function on_change()
                -- Node: Im assuming its a a file/directory under cursor in filetree
                local node = api.tree.get_node_under_cursor()
                local dir = nil

                if not node or not node.absolute_path then
                    return
                end

                if node.type == "directory" then
                    dir = node.absolute_path
                else
                    dir = vim.fs.dirname(node.absolute_path)
                end
                -- Set global working directory
                vim.api.nvim_set_current_dir(dir)
                vim.notify("cwd:" .. dir)
            end

            api.map.on_attach.default(bufnr)
            vim.keymap.set("n", "<C-c>", on_change, opts("CD without nvim-tree"))
        end,
    },
}
