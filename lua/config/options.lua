local o = vim.o
local g = vim.g
local indent = 4

o.clipboard = 'unnamedplus'
o.encoding = 'utf-8'
-- opt.matchpairs = { '(:)', '{:}', '[:]', '<:>' }
o.syntax = 'enable'

-- indention
o.autoindent = true
o.expandtab = true
o.tabstop = indent
o.shiftwidth = 0
o.smartindent = true
o.softtabstop =  -1

-- search
o.hlsearch = true
o.ignorecase = true
o.smartcase = true
-- opt.wildignore = opt.wildignore + { '*/node_modules/*', '*/.git/*', '*/vendor/*' }
o.wildmenu = true

-- ui
o.cursorline = true
o.laststatus = 2
o.list = true
-- opt.listchars = {
--   tab = '❘-',
--   trail = '·',
--   lead = '·',
--   extends = '»',
--   precedes = '«',
--   nbsp = '×',
-- }
o.mouse = 'a'
o.number = true
o.rnu = true
o.scrolloff = 18
o.showmode = false
o.sidescrolloff = 3 -- Lines to scroll horizontally
o.signcolumn = 'yes'
o.splitbelow = true -- Open new split below
o.splitright = true -- Open new split to the right
o.wrap = false

-- backups
o.backup = false
o.swapfile = false
o.writebackup = false

-- autocomplete
o.autocomplete = true
vim.opt.completeopt = {'noselect','menu','menuone','popup'}

-- opt.shortmess = opt.shortmess + { c = true }

-- theme
o.termguicolors = true

-- set border for all windows
o.winborder = 'rounded'

--netrw
g.netrw_keepdir = 0 --keep curr and browsing dir synced
g.netrw_winsize = 15 -- change split size
g.netrw_banner= 0 -- USE I to show banner temp
