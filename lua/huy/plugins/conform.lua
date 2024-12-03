return function()
	require("conform").setup({
		formatters_by_ft = {
			javascript = { "biome", stop_after_first = true },
			typescript = { "biome", stop_after_first = true },
			html = { "prettierd", "rustywind" },
			rust = { "rustfmt", stop_after_first = true },
			lua = { "stylua", stop_after_first = true },

			python = { "ruff_fix", "ruff_format", "ruff_organize_imports", stop_after_first = false },
			go = { "goimports", "gofmt", stop_after_first = true },
		},
		-- format_on_save = {
		-- 	quiet = true,
		-- 	timeout_ms = 500,
		-- 	lsp_fallback = true,
		-- },
	})
	require("conform").formatters.biome = {
		args = { "format", "--stdin-file-path", "$FILENAME", "--use-editorconfig", "true" },
	}
end
