return function()
	require("conform").setup({
		formatters_by_ft = {
			javascript = { "oxfmt" },
			typescript = { "oxfmt" },
			html = { "oxfmt" },
			rust = { "rustfmt", stop_after_first = true },
			lua = { "stylua", stop_after_first = true },
			typescriptreact = { "oxfmt" },
			javascriptreact = { "oxfmt" },
			svelte = { "prettierd", "rustywind" },
			jsonc = { "prettierd" },
			json = { "jq" },
			typespec = { "typespec" },
			just = { "just" },
			yaml = { "yq" },
			toml = { "taplo" },
			css = { "oxfmt" },
			php = { "pretty-php" },

			python = { "ruff_fix", "ruff_format", "ruff_organize_imports", stop_after_first = false },
			go = { "goimports", "gofmt", stop_after_first = true },
			sql = { "sqlfmt", stop_after_first = true },
		},
		format_after_save = {
			quiet = true,
			timeout_ms = 500,
			lsp_fallback = true,
		},
	})
end
