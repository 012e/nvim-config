return function()
	require("catppuccin").setup({
		transparent_background = false,
		show_end_of_buffer = false,
		integrations = {
			dap = {
				enabled = true,
				enable_ui = true, -- enable nvim-dap-ui
			},
			fidget = true,
			gitsigns = true,
			harpoon = true,
			leap = true,
			lsp_trouble = true,
			markdown = true,
			mason = true,
			neotree = true,
			treesitter = true,
			telescope = {
				enabled = true,
				-- style = "nvchad"
			},
			cmp = true,
			indent_blankline = {
				enabled = true,
				colored_indent_levels = true,
			},
			native_lsp = {
				enabled = true,
			},
		},
	})
	vim.cmd("colorscheme catppuccin-mocha")
end
