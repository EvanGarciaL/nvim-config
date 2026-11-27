-- Leader mappings should come before all else
-- Considering calling require options in lazynvim
require("config.lazynvim") --./options.lua loaded in lazynvim.lua
require("config.lsp")
require("config.options")
require("config.keymappings")
require("config.cmds")
