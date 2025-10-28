local set = vim.opt
local global = vim.g

global.mapleader = " " -- leader key

global.loaded_netrw = 0
global.loaded_netrwPlugin = 0

-- spelling
set.spell = false
set.spelllang = { "en_us" }

-- styling
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true
vim.g.rust_recommended_style = false

-- UI {
-- set.guicursor = ""
vim.o.termguicolors = false
-- set.cursorline = true
set.wrap = true
set.linebreak = true
set.cmdheight = 0
set.laststatus = 0
set.title = true
set.titlestring = "%t%m%r [%l/%L]"
set.winblend = 0
set.colorcolumn = "80"
set.number = true
set.relativenumber = true
-- set.signcolumn = 'yes'
vim.cmd([[set shm+=I]]) -- no welcome screen
-- }

-- misc {
set.smartcase = true
set.ignorecase = true
set.scrolloff = 10
set.mouse = "a"
set.list = false
set.updatetime = 300
vim.opt.listchars = { tab = "❯ ", eol = "↲", trail = "-" }
vim.opt.autoread = true
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
	command = "if mode() != 'c' | checktime | endif",
	pattern = "*",
})
vim.api.nvim_create_autocmd("FileChangedShellPost", {
	pattern = "*",
	callback = function()
		-- Set the highlight group to 'WarningMsg'
		vim.cmd("echohl WarningMsg")
		-- Display the message
		print("File changed on disk. Buffer reloaded.")
		-- Clear the highlight group
		vim.cmd("echohl None")
	end,
	desc = "Notify when file is changed on disk and reloaded",
})
-- }

-- undo {
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = os.getenv("HOME") .. "/.cache/vim/undodir"
vim.opt.undofile = true
-- }

-- vim.cmd {
vim.cmd("autocmd BufEnter * set formatoptions-=cro") -- disable auto comment
vim.cmd("set fcs=eob:\\ ")
-- }

vim.filetype.add({
	extension = {
		http = "http",
	},
})
