return function()
	require("bqf").setup({
		auto_enable = true,
		auto_resize_height = true,
		preview = {
			winblend = 0,
			border = "rounded",
			show_title = true,
			show_scroll_bar = true,
			win_height = 15,
			win_vheight = 15,
			delay_syntax = 50,
			-- Skip preview for huge files to keep the qf window responsive
			should_preview_cb = function(bufnr)
				local fsize = vim.fn.getfsize(vim.api.nvim_buf_get_name(bufnr))
				return fsize <= 100 * 1024
			end,
		},
		func_map = {
			-- Keep `<C-v>`/`<C-x>`/`<C-t>` defaults; free up `zf` for fzf filter
			split = "<C-x>",
			vsplit = "<C-v>",
			tab = "<C-t>",
			fzffilter = "zf",
		},
		filter = {
			fzf = {
				action_for = { ["ctrl-s"] = "split", ["ctrl-t"] = "tab drop" },
				extra_opts = { "--bind", "ctrl-o:toggle-all", "--prompt", "> " },
			},
		},
	})
end
