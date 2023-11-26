local M = {}

-- utils {{{
local def_opts = { noremap = true, silent = true }

local function n(key, action, opt)
	if opt == nil then
		vim.keymap.set("n", key, action, def_opts)
	else
		vim.keymap.set("n", key, action, opt)
	end
end

local function i(key, action, opt)
	if opt == nil then
		vim.keymap.set("i", key, action, def_opts)
	else
		vim.keymap.set("i", key, action, opt)
	end
end

local function v(key, action, opt)
	if opt == nil then
		vim.keymap.set("v", key, action, def_opts)
	else
		vim.keymap.set("v", key, action, opt)
	end
end

local function nv(key, action, opt)
	n(key, action, opt)
	v(key, action, opt)
end

local function any(key, action, opt)
	n(key, action, opt)
	i(key, action, opt)
	v(key, action, opt)
end

local function nl(key, action, opt)
	n("<leader>" .. key, action, opt)
end

local function il(key, action, opt)
	i("<leader>" .. key, action, opt)
end

local function vl(key, action, opt)
	v("<leader>" .. key, action, opt)
end

local function anyl(key, action, opt)
	any("<leader>" .. key, action, opt)
end

local function cmd(command)
	return "<cmd>" .. command .. "<cr>"
end
--
local function lua(command)
	return cmd("lua " .. command)
end

local function insert_cmd(command)
	return "<C-o>" .. command
end

-- }}}

-- disabled keys {
any("<F1>", "")
-- }

-- miscs {
n("<ESC>", cmd("noh"))
n("U", cmd("UndotreeToggle"))
nl("cf", cmd("FormatAuto"))
any("<M-C-L>", cmd("FormatAuto"))

i("<C-Return>", insert_cmd("o"))
i("<C-S-Return>", insert_cmd("O"))
any("<C-s>", "<ESC>" .. cmd("w"))

-- move line up/down
v("J", ":m '>+1<CR>gv=gv")
v("K", ":m '<-2<CR>gv=gv")

-- buffer management
n("<C-S-L>", cmd("bnext"))
n("<C-S-H>", cmd("bprevious"))
any("<C-S-S>", cmd('lua require("harpoon.mark").toggle_file()'))
any("<C-H>", cmd('lua require("harpoon.ui").nav_prev()'))
any("<C-L>", cmd('lua require("harpoon.ui").nav_next()'))
any("<F29>", cmd('lua require("harpoon.ui").toggle_quick_menu()')) -- ctrl + f9
nl("<leader>", cmd('lua require("harpoon.ui").toggle_quick_menu()'))

-- auto center searches
n("n", "nzzzv")
n("N", "Nzzzv")

-- aliases
i( -- on new line {}
	"<M-[>",
	[[{
}]] .. insert_cmd("O")
)
i("<M-;>", "<C-o>A;<ESC>")
n("<M-;>", "A;<ESC>")
i("<M-,>", "<C-o>A,<ESC>")
n("<M-,>", "A,<ESC>")

nl("o", "o<ESC>")
nl("O", "O<ESC>")
-- }

-- movement {
nv("<C-k>", "<C-u>zz") -- doesn't work, had to override inside lsp-zero config
nv("<C-j>", "<C-d>zz")
nv("<M-C-K>", "<C-y>2kzz")
nv("<M-NL>", "<C-e>2jzz")
nv("{", "{zz")
nv("}", "}zz")
nv("<M-k>", "kkzz")
nv("<M-j>", "jjzz")

-- insert mode movements {
i("<C-l>", insert_cmd("l"))
i("<C-h>", insert_cmd("h"))
-- }

-- clipboard {
n("gp", "`[v`]")
n("<C-c>", '"+yy<CMD>echo "copied line"<cr>')
i("<C-c>", '<ESC>"+yy<CMD>echo "copied line"<cr>a')
v("<C-c>", '"+y' .. cmd('echo "copied selection"<cr>'))
nl("y", '"+y')
vl("y", '"+y')
-- }

-- indenting {
n("<Tab>", ">>")
n("<S-Tab>", "<<")
v("<Tab>", ">gv")
v("<S-Tab>", "<gv")
-- }

-- Comment {
n("<C-_>", function()
	require("Comment.api").toggle.linewise.current()
end)
i("<C-_>", function()
	require("Comment.api").toggle.linewise.current()
end)
v("<C-_>", "<ESC><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>")
-- }

-- Filesys tree {
any("<C-;>", "<ESC>" .. cmd("Neotree filesystem reveal position=float toggle"))
-- }

-- Telescope {
local telescope_default_theme = require("telescope.themes").get_dropdown({ previewer = false })
local telescope_builtin = require("telescope.builtin")
-- n("<F5>", cmd("Find"))
nl("/", telescope_builtin.current_buffer_fuzzy_find)
nl("ce", telescope_builtin.diagnostics)
nl("cs", telescope_builtin.lsp_document_symbols)
nl("fb", telescope_builtin.buffers)
nl("ff", function()
	-- if require("huy-utils.git").in_git_repo() then
		-- telescope_builtin.git_files(telescope_default_theme)
	-- else
		telescope_builtin.find_files(telescope_default_theme)
	-- end
end)
nl("fF", "<cmd>Telescope find_files previewer=false hidden=true<cr>")
nl("fg", function()
	telescope_builtin.git_files(telescope_default_theme)
end)
nl("fk", telescope_builtin.keymaps)
nl("fr", telescope_builtin.live_grep)
nl("p", telescope_builtin.registers)
-- }

-- Buffer movement {
nl("k", cmd("SmartCursorMoveUp"))
nl("j", cmd("SmartCursorMoveDown"))
nl("l", cmd("SmartCursorMoveRight"))
nl("h", cmd("SmartCursorMoveLeft"))
-- }

-- {
any("<F33>", require("huy-utils/runner").run)
-- }

-- insert mode editing {{{
i("<M-l>", insert_cmd("A"))
i("<M-h>", insert_cmd("I"))
-- }}}

return M
