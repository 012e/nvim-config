return function()
	local null_ls = require("null-ls")

	local sources = {
		null_ls.builtins.formatting.goimports, -- go
		null_ls.builtins.formatting.prettierd, -- the web
		null_ls.builtins.formatting.prettierd, -- the web
		null_ls.builtins.formatting.stylua, -- lua
		null_ls.builtins.formatting.black, -- python
		-- null_ls.builtins.formatting.shfmt, -- shell
		null_ls.builtins.formatting.rustfmt, -- rust
	}

	local function can_format()
		return ((vim.g.nofm ~= "true") and (vim.g.nofm ~= true))
	end

	-- format on save
	local augroup = vim.api.nvim_create_augroup("LspFormatting", {})
	null_ls.setup({
		debug = true,
		sources = sources,
	})
end
