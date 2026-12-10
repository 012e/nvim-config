return function()
	require("catppuccin").setup({
		-- Follow 'background', which Neovim detects from the terminal's background color
		-- (re-running :colorscheme whenever it changes)
		flavour = "auto",
		background = { light = "latte", dark = "mocha" },
		transparent_background = vim.fn.has("wsl") == 0, -- opaque on WSL
		show_end_of_buffer = false,
		integrations = {
			dap = {
				enabled = true,
				enable_ui = true, -- enable nvim-dap-ui
			},
			diff_view = true,
			indent_blankline = {
				enabled = true,
				scope_color = "", -- catppuccin color (eg. `lavender`) Default: text
				colored_indent_levels = false,
			},
			fidget = true,
			gitsigns = {
				enabled = true,
				-- align with the transparent_background option by default
				transparent = false,
			},
			harpoon = true,
			leap = true,
			lsp_trouble = true,
			markdown = true,
			mason = true,
			neotree = true,
			treesitter = true,
			treesitter_context = true,
			nvim_surround = true,
			semantic_tokens = true,
			telescope = {
				enabled = true,
				style = "nvchad",
			},
			cmp = true,
			blink_cmp = {
				style = "bordered",
			},
			native_lsp = {
				enabled = true,
			},
		},
	})
	vim.cmd("colorscheme catppuccin")
end
