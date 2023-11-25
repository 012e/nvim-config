local function scala()
	return {
		exe = "scalafmt",
		args = { "--stdin" },
		stdin = true,
	}
end

local function htmldjango()
	return { exe = "djlint", args = { "--reformat", "--indent", "2", "-" }, stdin = true }
end

local function eruby()
	return { exe = "erb-format", args = { "--stdin" }, stdin = true }
end

local function ruby()
	return { exe = "rufo", args = {"--simple-exit"}, stdin = true }
end
return function()
	-- Provides the Format, FormatWrite, FormatLock, and FormatWriteLock commands
	require("formatter").setup({
		-- Enable or disable logging
		logging = true,
		-- Set the log level
		log_level = vim.log.levels.WARN,
		-- All formatter configurations are opt-in
		filetype = {
			css = { require("formatter.filetypes.html").prettier },
			go = { require("formatter.filetypes.go").goimports },
			html = { require("formatter.filetypes.html").prettier },
			javascript = { require("formatter.filetypes.javascript").clangformat },
			json = { require("formatter.filetypes.json").prettier },
			jsonc = { require("formatter.filetypes.json").prettier },
			lua = { require("formatter.filetypes.lua").stylua },
			python = { require("formatter.filetypes.python").black },
			rust = { require("formatter.filetypes.rust").rustfmt },
			svelte = { require("formatter.filetypes.svelte").prettier },
			typescript = { require("formatter.filetypes.typescript").clangformat },
			yaml = { require("formatter.filetypes.yaml").yamlfmt },
			scala = { scala },
			ruby = { ruby },
			htmldjango = { htmldjango },
			eruby = { eruby },

			["*"] = {
				require("formatter.filetypes.any").remove_trailing_whitespace,
			},
		},
	})
end
