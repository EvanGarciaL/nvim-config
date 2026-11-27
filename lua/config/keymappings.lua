vim.keymap.set('i', "kj", "<ESC>")
vim.keymap.set('n', "<Leader>e", "<cmd>:Lex<CR>")

--vim.api.nvim_create_autocmd('lslp, { callback = function(ev)
        --local client = vim.lsp.get_client_by_id(ev.data.client_id)
--end
