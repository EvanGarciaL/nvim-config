# Neovim Configuration Reference

This is a Neovim configuration written in Lua, using `lazy.nvim` for plugin management and Neovim's native LSP API (`vim.lsp.config` / `vim.lsp.enable`).

## Project Structure

```
.
├── init.lua                # Entry Point
├── lazy-lock.json
├── lsp
│   ├── basedpyright.lua    # Python LSP config
│   ├── clangd.lua          # C/C++ LSP config
│   ├── lua_ls.lua          # LuaLS config specs
│   ├── marksman.lua        # Markdown LSP config
│   ├── tailwindcss.lua     # Tailwind CSS LSP config
│   └── vtsls.lua           # TypeScript/TSX/JS LSP config
├── lua
│   ├── config
│   │   ├── cmds.lua        # User-defined Commands
│   │   ├── init.lua        # Config loader
│   │   ├── keymappings.lua # Keymappings
│   │   ├── lazynvim.lua    # Lazynvim Setup
│   │   ├── lsp.lua         # LSP & Diagnostics Setup
│   │   └── options.lua     # User Options
│   └── plugins             # Plugin Specs
│       ├── colorscheme.lua # Colorscheme config (transparent)
│       ├── fzf.lua         # fzf-lua fuzzy finder
│       ├── lualine.lua     # Statusline
│       ├── markview.lua    # Inline Markdown renderer
│       ├── mason.lua       # LSP/linter/formatter installer
│       ├── nvim-tree.lua   # File tree explorer
│       └── treesitter.lua  # Tree-sitter parsers & highlighting
└── README.md
```

## Keybindings & Commands

Leader key is `<Space>` (`localleader` is `\`).

### General
- `kj` (Insert) — Exit Insert mode (`<ESC>`)
- `:ReloadConfig` — Clear cached `config.*` modules (excluding `config.lazynvim`) and re-source `init.lua`

### File Navigation (`nvim-tree.lua` & `fzf-lua`)
- `<leader>e` — Toggle file tree (`nvim-tree`)
- `<C-c>` (in `nvim-tree`) — Set global `cwd` to hovered directory without re-rooting tree
- `<leader>ff` — Find files
- `<leader>fg` — Live grep (`ripgrep`)
- `<leader>fb` — Open buffers
- `<leader>fh` — Neovim help tags
- `<leader>fd` — Document diagnostics

### LSP (buffer-local on `LspAttach` + Neovim defaults)
- `gd` — Go to definition
- `<leader>fm` — Format buffer
- `K` — Hover documentation (built-in)
- `grn` / `gra` / `gri` / `grr` / `grt` — Rename / Code action / Implementation / References / Type definition (built-in)
- `[d` / `]d` / `<C-w>d` — Previous / Next / Floating diagnostic (built-in)
