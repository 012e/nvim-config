return function()
	require("conform").setup({
		formatters_by_ft = {
			javascript = { "prettierd", stop_after_first = true },
			typescript = { "prettierd", stop_after_first = true },
			html = { "prettierd", "rustywind" },
			rust = { "rustfmt", stop_after_first = true },
			lua = { "stylua", stop_after_first = true },
			typescriptreact = { "prettierd", "rustywind" },
			javascriptreact = { "prettierd", "rustywind" },
			svelte = { "prettierd", "rustywind" },
			jsonc = { "prettierd" },
			json = { "jq" },

			python = { "ruff_fix", "ruff_format", "ruff_organize_imports", stop_after_first = false },
			go = { "goimports", "gofmt", stop_after_first = true },
			sql = { "sqlfmt", stop_after_first = true },
		},
		format_on_save = {
			quiet = true,
			timeout_ms = 500,
			lsp_fallback = true,
		},
	})
	require("conform").formatters.biome = {
		args = { "format", "--stdin-file-path", "$FILENAME", "--use-editorconfig", "true" },
	}
end
