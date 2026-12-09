return function()
	require("fff").setup({
		prompt = "> ",
		title = "Files",
		layout = {
			height = 0.85,
			width = 0.85,
			prompt_position = "top",
			preview_position = "right",
			preview_size = 0.5,
			border = "rounded",
		},
		keymaps = {
			close = "<Esc>",
			-- Keep the <C-j>/<C-k> muscle memory from the Telescope setup
			move_up = { "<Up>", "<C-p>", "<C-k>" },
			move_down = { "<Down>", "<C-n>", "<C-j>" },
			-- Match the <C-x>/<C-v>/<C-t> split keys used in nvim-bqf and Telescope
			select_split = "<C-x>",
			select_vsplit = "<C-v>",
			select_tab = "<C-t>",
			send_to_quickfix = "<C-q>", -- lands in the nvim-bqf quickfix window
		},
		git = {
			status_text_color = true,
		},
	})
end
