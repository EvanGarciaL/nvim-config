vim.lsp.enable({
    "lua_ls",
    "vtsls",
    "basedpyright",
    "clangd",
    "superhtml",
    "emmet_language_server",
    "marksman",
    "tailwindcss",
    "vue_ls",
})

vim.diagnostic.config({
    virtual_text = true,
    severity_sort = true,
})

-- vim.api.nvim_create_augroup('LspConfig', {clear = true})

vim.api.nvim_create_autocmd("LspAttach", {
    --TODO: Create helper function to decouple capability setup and defintion (modularity)
    group = vim.api.nvim_create_augroup("LspConfig", { clear = true }),
    -- Setup LSP completion, inlay hints and formatting on LspAttach to current buffer
    callback = function(ev)
        -- Check if client exists
        local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))

        --Trigger autocompletion on each keypress
        if client:supports_method("textDocument/completion") then
            local chars = {}
            for i = 32, 126 do
                table.insert(chars, string.char(i))
            end
            client.server_capabilities.completionProvider.triggerCharacters = chars
            vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
        end

        -- Enable inlayHints
        if client:supports_method("textDocument/inlayHint") then
            vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
        end
        -- Enable goto defintion via 'gd'
        if client:supports_method("textDocument/definition") then
            vim.keymap.set("n", "gd", function()
                vim.lsp.buf.definition()
            end, { buffer = ev.buf })
        end
        -- Set formatting keybinding
        if client:supports_method("textDocument/formatting") then
            vim.keymap.set("n", "<Leader>fm", function()
                vim.lsp.buf.format({ async = true, bufnr = ev.buf })
            end, { buffer = ev.buf, desc = "Format buffer" })
        end
    end,
})


vim.api.nvim_set_hl(0, "DiagnosticVirtualTextError", { link = "DiagnosticError" })
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextWarn", { link = "DiagnosticWarn" })
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextInfo", { link = "DiagnosticInfo" })
vim.api.nvim_set_hl(0, "DiagnosticVirtualTextHint", { link = "DiagnosticHint" })
