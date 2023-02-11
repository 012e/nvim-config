return function()
	require("leap").add_default_mappings()
	vim.g["surround_no_mappings"] = 1
	-- Just the defaults copied here.
	vim.keymap.set("n", "ds", "<Plug>Dsurround")
	vim.keymap.set("n", "cs", "<Plug>Csurround")
	vim.keymap.set("n", "cS", "<Plug>CSurround")
	vim.keymap.set("n", "ys", "<Plug>Ysurround")
	vim.keymap.set("n", "yS", "<Plug>YSurround")
	vim.keymap.set("n", "yss", "<Plug>Yssurround")
	vim.keymap.set("n", "ySs", "<Plug>YSsurround")
	vim.keymap.set("n", "ySS", "<Plug>YSsurround")

	vim.api.nvim_create_autocmd("User", {
		pattern = "LeapLeave",
		command = 'execute "normal zz"',
	})
end
