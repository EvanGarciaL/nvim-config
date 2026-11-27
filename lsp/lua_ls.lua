---@type vim.lsp.Config
return {
    cmd = { 'lua-language-server' },
    filetypes = { 'lua' },
    root_dir = function(bufnr, on_dir)
        local root = vim.fs.root(bufnr, { '.luarc.json', '.luarc.jsonc', '.git' })
        if root then
            on_dir(root)
        else
            on_dir(vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
        end
    end,
    settings = {
        Lua = {
            runtime = {
                version = 'LuaJIT',
            },
            workspace = {
                library = {
                    vim.env.VIMRUNTIME
                },
                format = {
                    enable = true,
                    defaultConfig = {
                        indent_style = "space",
                        indent_size = "4",
                        space_around_table_field_list = "true",
                        space_before_inline_comment = "keep",
                        space_before_attribute = "true",
                        space_before_closure_open_parenthesis = "true",
                        align_function_params = "true",
                        align_continuous_assign_statement = "true",
                        align_continuous_rect_table_field = "true",
                        align_array_table = "true",
                        align_continuous_inline_comment = "true"
                    }
                }
            }
        }
    }
}
