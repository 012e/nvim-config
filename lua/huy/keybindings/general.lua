local u = require("huy.keybindings.utils")

local function get_current_buffer_content()
	local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
	return table.concat(lines, "\n")
end

local function get_current_buffer_relative_path()
	return vim.fn.fnamemodify(vim.fn.expand("%:h"), ":p:~:.")
end

-- random keybindings
u.n("gp", "`[v`]")
u.n("<C-c>", '"+yy<CMD>echo "copied line"<cr>')
u.i("<C-c>", '<ESC>"+yy<CMD>echo "copied line"<cr>a')
u.v("<C-c>", '"+y' .. u.cmd('echo "copied selection"<cr>'))
u.nl("y", '"+y')
u.vl("y", '"+y')
u.nl("o", "o<ESC>")
u.nl("O", "O<ESC>")
u.any("<F1>", "")
u.n("<ESC>", u.cmd("noh"))
u.n("U", u.cmd("UndotreeToggle"))
u.any("<C-k><C-d>", u.cmd("Format"))
u.i("<C-Return>", u.insert_cmd("o"))
u.i("<C-S-Return>", u.insert_cmd("O"))
u.any("<C-s>", "<ESC>" .. u.cmd("w"))
u.nl("<C-c>", function()
	local content = get_current_buffer_content()
	local buffer_name = get_current_buffer_relative_path()
	local comment_string = string.format(vim.api.nvim_get_option_value("commentstring", {}) .. "\n\n", buffer_name)
	content = comment_string .. content
	vim.fn.setreg("+", content)
	print("Copied current buffer content with comment header to clipboard")
end)

-- undo
u.any("<C-y>", "<C-r>")

-- code runner
u.any("<F33>", require("huy-utils/runner").run)

-- auto center searches
u.n("n", "nzzzv")
u.n("N", "Nzzzv")

-- move line up/down
u.v("J", ":m '>+1<CR>gv=gv")
u.v("K", ":m '<-2<CR>gv=gv")

-- indenting
u.n("<Tab>", ">>")
u.n("<S-Tab>", "<<")
u.v("<Tab>", ">gv")
u.v("<S-Tab>", "<gv")

-- file tree
u.any("<C-;>", "<ESC>" .. u.cmd("Neotree filesystem reveal position=float toggle"))
u.any("<C-S-:>", "<ESC>" .. u.cmd("Oil --float"))

u.any("<C-Tab>", "<C-^>")

-- commenting
vim.keymap.set({ "x", "o" }, "", "gc", { remap = true })
vim.keymap.set({ "n", "x", "o" }, "", "gcc", { remap = true })
vim.keymap.set("n", "<C-/>", "gcc", { remap = true, desc = "Toggle line comment" })
vim.keymap.set("v", "<C-/>", "gc", { remap = true, desc = "Toggle selection comment" })
