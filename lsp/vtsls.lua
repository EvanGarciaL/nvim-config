---@type vim.lsp.Config
return {
    cmd = { 'vtsls', '--stdio' },
    filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
    root_markers = { 'tsconfig.json', 'jsconfig.json', 'package.json', '.git' },
    settings = {
        typescript = {
            -- reportStyleChecksAsWarnings = true,
            inlayHints = { parameterNames = { enabled = "literals" } },
        },
        javascript = {
            -- mirrors typescript.* for JS/JSX
        },
        vtsls = {
            autoUseWorkspaceTsdk = true, -- use project's local node_modules/typescript
        },
    }
}
