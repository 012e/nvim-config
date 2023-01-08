local set      = vim.opt
local global   = vim.g

global.mapleader = " " -- leader key

global.loaded_netrw = 0
global.loaded_netrwPlugin = 0

-- spelling
set.spell = true
set.spelllang = { 'en_us' }

-- UI {{{
set.termguicolors = true
set.laststatus = 0
set.cmdheight = 0
set.title = true
set.titlestring = "%t%m%r [%l/%L]"
set.colorcolumn = "80"
vim.cmd[[set shm+=I]] -- no welcome screen
-- }}}

-- undo {{{
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.opt.undofile = true
-- }}}

-- vim.cmd {{{
vim.cmd("autocmd BufEnter * set formatoptions-=cro") -- disable auto comment
vim.cmd("set foldmethod=marker")  -- folding
-- }}}
