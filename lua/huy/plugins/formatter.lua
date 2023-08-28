return function()
	-- Utilities for creating configurations
	local util = require("formatter.util")

	-- Provides the Format, FormatWrite, FormatLock, and FormatWriteLock commands
	require("formatter").setup({
		-- Enable or disable logging
		logging = true,
		-- Set the log level
		log_level = vim.log.levels.WARN,
		-- All formatter configurations are opt-in
		filetype = {
			lua = {
				require("formatter.filetypes.lua").stylua,
			},
			rust = {
				require("formatter.filetypes.rust").rustfmt,
			},
			python = {
				require("formatter.filetypes.python").black,
			},
			go = {
				require("formatter.filetypes.go").goimports,
			},
			javascript = {
				require("formatter.filetypes.javascript").clangformat,
			},
			typescript = {
				require("formatter.filetypes.typescript").clangformat,
			},
			jsonc = {
				require("formatter.filetypes.json").prettier,
			},
			json = {
				require("formatter.filetypes.json").prettier,
			},
			yaml = {
				require("formatter.filetypes.yaml").yamlfmt,
			},

			-- Use the special "*" filetype for defining formatter configurations on
			-- any filetype
			["*"] = {
				-- "formatter.filetypes.any" defines default configurations for any
				-- filetype
				require("formatter.filetypes.any").remove_trailing_whitespace,
			},
		},
	})
end
