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
-- set.updatetime = 300
vim.opt.listchars = { tab = "❯ ", eol = "↲", trail = "-" }
-- }

-- filetype {
-- The name of the augroup for better management
-- Ensure the augroup exists and is cleared on startup
vim.api.nvim_create_autocmd("FileType", {
	callback = function(event)
		local bufnr = event.buf

		-- Check if the filetype is currently 'sh' or 'lua' (or some other default)
		-- We only proceed if the filetype hasn't been explicitly set to 'python' yet,
		-- or if it's currently a generic shell type.
		local current_ft = vim.bo[bufnr].filetype
		if current_ft ~= "python" then
			-- Get the first line of the buffer
			local lines = vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)
			local first_line = lines[1] or ""

			-- Custom shebang check for 'uv run --script'
			if string.match(first_line, "^#!.*-S%s+uv%s+run%s+--script") then
				vim.bo[bufnr].filetype = "python"
				-- Stop execution here since we've set the filetype
				return
			end

			-- Standard Python shebang check (e.g., #!/usr/bin/env python)
			if string.match(first_line, "^#!.*/env%s+python") or string.match(first_line, "^#!.*/python[%d%.]*") then
				vim.bo[bufnr].filetype = "python"
				-- Stop execution here
				return
			end
		end
	end,
})
-- }

-- autoread {
vim.opt.autoread = true
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
	command = 'set autoread | au CursorHold * checktime | call feedkeys("lh")',
	pattern = "*",
})

vim.api.nvim_create_autocmd("FileChangedShellPost", {
	pattern = "*",
	callback = function()
		vim.cmd("echohl WarningMsg")
		print("File changed on disk. Buffer reloaded.")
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
