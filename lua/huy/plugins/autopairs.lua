return function()
	require("nvim-autopairs").setup({
		check_ts = true,
	})
	require("nvim-autopairs").remove_rule('"')
	require("nvim-autopairs").remove_rule("'")
end
