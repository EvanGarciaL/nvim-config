---@type vim.lsp.Config
return {
    cmd = { 'clangd' },
    filetypes = { 'c', 'cpp', 'objc', 'cuda'},
    root_markers = { 'compile_commands.json', 'compile_flags.txt', '.clangd', '.git', 'make' }
}
