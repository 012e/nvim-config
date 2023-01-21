-- utils {{{
local def_opts = { noremap = true, silent = true }

local function n(key, action)
	vim.keymap.set("n", key, action, def_opts)
end

local function i(key, action)
	vim.keymap.set("i", key, action, def_opts)
end

local function v(key, action)
	vim.keymap.set("v", key, action, def_opts)
end

local function nv(key, action)
	n(key, action)
	v(key, action)
end

local function any(key, action)
	n(key, action)
	i(key, action)
	v(key, action)
end

local function nl(key, action)
	n("<leader>" .. key, action)
end

local function il(key, action)
	i("<leader>" .. key, action)
end

local function vl(key, action)
	v("<leader>" .. key, action)
end

local function anyl(key, action)
	any("<leader>" .. key, action)
end

local function cmd(command)
	return "<cmd>" .. command .. "<cr>"
end

local function lua(command)
	return cmd("lua " .. command)
end

local function insert_cmd(command)
	return "<C-o>" .. command
end

-- }}}

-- miscs {{{
n("<ESC>", cmd("noh"))
n("U", cmd("UndotreeToggle"))
n("<cr>", "zz")

-- save file
i("<C-Return>", insert_cmd("o"))
i("<C-S-Return>", insert_cmd("O"))
any("<C-s>", cmd("w"))

-- move line up/down
v("J", ":m '>+1<CR>gv=gv")
v("K", ":m '<-2<CR>gv=gv")

-- buffer management
n("<C-S-l>", cmd("bnext"))
n("<C-S-h>", cmd("bprevious"))
any("<C-S-S>", function()
	require("grapple").toggle()
	if require("grapple").exists() then
		print("added to Grapple " .. "`" .. vim.fn.expand("%:t") .. "`")
	else
		print("removed from Grapple " .. "`" .. vim.fn.expand("%:t") .. "`")
	end
end)
any("<C-H>", cmd("GrappleCycle forward"))
any("<C-L>", cmd("GrappleCycle backward"))
any("<F29>", cmd("GrapplePopup tags"))

-- auto center searches
n("n", "nzzzv")
n("N", "Nzzzv")

-- aliases
i(-- on new line {}
	"<M-[>",
	[[{
}]] .. insert_cmd("O")
)
any("<F33>", cmd("!make"))
nl("o", "o<ESC>")
nl("O", "O<ESC>")
-- }}}

-- movement {{{
nv("<M-k>", "<C-u>zz")
nv("<M-j>", "<C-d>zz")
nv("<M-C-K>", "<C-y>2kzz")
nv("<M-NL>", "<C-e>2jzz")
nv("{", "{zz")
nv("}", "}zz")

-- insert mode movements {{{
i("<C-l>", insert_cmd("l"))
i("<C-h>", insert_cmd("h"))
-- }}}

-- clipboard {{{
n("<C-c>", '"+yy<CMD>echo "copied line"<cr>')
i("<C-c>", '<ESC>"+yy<CMD>echo "copied line"<cr>a')
v("<C-c>", '"+y' .. cmd('echo "copied selection"<cr>'))
nl("y", '"+y')
vl("y", '"+y')
-- }}}

-- indenting {{{
n("<Tab>", ">>")
n("<S-Tab>", "<<")
v("<Tab>", ">gv")
v("<S-Tab>", "<gv")
-- }}}

-- Lsp {{{
vim.keymap.set("n", "<F2>", cmd('lua require("renamer").rename()'), { remap = true })
-- }}}

-- Comment {{{
n("<C-_>", function()
	require("Comment.api").toggle.linewise.current()
end)
i("<C-_>", function()
	require("Comment.api").toggle.linewise.current()
end)
v("<C-_>", "<ESC><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>")
-- }}}

-- Filesys tree {{{
any("<C-;>", cmd("Neotree filesystem reveal right"))
any("<C-S-:>", cmd("Neotree close"))
-- }}}

-- Telescope {{{
local telescope_builtin = require("telescope.builtin")
n("<F5>", telescope_builtin.find_files)
nl("ff", telescope_builtin.find_files)
nl("fy", cmd("Telescope neoclip default"))
nl("fg", telescope_builtin.live_grep)
nl("fb", telescope_builtin.buffers)
nl("/", telescope_builtin.current_buffer_fuzzy_find)
nl("<F5>", cmd("lua require('telescope').extensions.frecency.frecency({ workspace = 'CWD' })"))
nl("p", telescope_builtin.registers)
-- }}}

-- Buffer movement {{{
n("<M-l>", cmd("SmartCursorMoveRight"))
n("<M-h>", cmd("SmartCursorMoveLeft"))
-- }}}

-- {{{
n("<F33>", function()
	local run_cmd = vim.g.autorun_cmd
	local git = require("huy-utils/git")
	local run_shell = require("huy-utils/run_shell")
	if run_cmd ~= nil then
		if git.in_git_repo() then
			git.run_shell_here("popupcmd", { run_cmd })
		else
			run_shell.just_run("popupcmd", { run_cmd })
		end
	else
		print("no command yet")
	end
end)
-- }}}
