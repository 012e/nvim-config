return function()
	require("neo-tree").setup({
		close_if_last_window = true,
		window = {
			position = "right",
			width = 30,
		},
		source_selector = {
			winbar = true,
		},
	})
end
