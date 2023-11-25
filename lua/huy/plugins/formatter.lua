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
	require("formatter").setup({
		logging = true,
		log_level = vim.log.levels.WARN,
		filetype = {
      -- vim.lsp.buf.format already have formatter for those
			-- javascript = { require("formatter.filetypes.javascript").clangformat },
			-- typescript = { require("formatter.filetypes.typescript").clangformat },
			-- json = { require("formatter.filetypes.json").prettier },
			-- jsonc = { require("formatter.filetypes.json").prettier },
			-- lua = { require("formatter.filetypes.lua").stylua },
			-- css = { require("formatter.filetypes.html").prettier },
			-- html = { require("formatter.filetypes.html").prettier },
			-- svelte = { require("formatter.filetypes.svelte").prettier },

			go = { require("formatter.filetypes.go").goimports },
			python = { require("formatter.filetypes.python").black },
			rust = { require("formatter.filetypes.rust").rustfmt },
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
