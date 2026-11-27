# Neovim Configuration Reference

This is a Neovim configuration written in Lua, using lazy.nvim for plugin management.

## Project Structure

```
.
├── init.lua                # Entry Point
├── lazy-lock.json
├── lsp
│   ├── lua_ls.lua          # LuaLS config specs
├── lua
│   ├── config
│   │   ├── cmds.lua        # User-defined Commands
│   │   ├── init.lua        # Config loader
│   │   ├── keymappings.lua # Keymappings
│   │   ├── lazynvim.lua    # Lazynvim Setup
│   │   ├── lsp.lua         # LSP Setup
│   │   └── options.lua     # User Options
│   └── plugins             # Plugin Specs
│       ├── gruvbox.lua
│       └── lualine.lua
└── README.md
```

##
