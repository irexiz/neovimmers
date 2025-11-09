local opt = vim.opt
local o = vim.o

opt.clipboard = 'unnamedplus'
opt.wrap = false
opt.scrolloff = 2
opt.foldenable = false
opt.foldmethod = 'manual'
opt.foldlevelstart = 99
opt.wildmode = 'list:longest'
opt.wildignore = '.hg,.svn,*~,*.png,*.jpg,*.gif,*.min.js,*.swp,*.o,vendor,dist,_site'
opt.vb = true
opt.colorcolumn = '100'
o.laststatus = 3
o.showmode = false

-- Indenting
o.expandtab = true
o.shiftwidth = 2
o.smartindent = true
o.tabstop = 2
o.softtabstop = 2

-- Smart case
opt.ignorecase = true
opt.smartcase = true

opt.fillchars = { eob = ' ' }

-- numbers
o.number = true
o.numberwidth = 2
o.ruler = false
o.relativenumber = true

-- disable vim intro
opt.shortmess:append 'sI'
opt.shortmess = opt.shortmess + { c = true }

o.signcolumn = 'yes'
o.splitright = true
o.splitbelow = true
o.timeoutlen = 400
o.undofile = true
o.updatetime = 250


opt.completeopt = { 'menuone', 'noselect', 'noinsert' }
