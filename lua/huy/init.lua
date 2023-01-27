require("huy/general")
require("huy/plugins")
require("huy/keybindings")
require("huy/autocmd")
require("huy/commands")
vim.opt.listchars:append("space:⋅")

require("indent_blankline").setup({
	space_char_blankline = " ",
	show_current_context = true,
	-- show_current_context_start = true,
})
