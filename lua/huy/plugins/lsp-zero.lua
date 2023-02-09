return function()
	local my_lsp_servers = {
		"sumneko_lua",
		"gopls",
		"html",
		"cssls",
		"tsserver",
		"pyright",
		"rust_analyzer",
		"ruby_ls",
	}

	local lsp = require("lsp-zero")
	lsp.preset("recommended")
	lsp.nvim_workspace()

	lsp.set_preferences({
		sign_icons = {},
	})

	-- Remap lsp keys {{{
	lsp.on_attach(function(client, bufnr)
		local map = function(mode, lhs, rhs)
			local opts = { remap = false, buffer = bufnr }
			vim.keymap.set(mode, lhs, rhs, opts)
		end
		map("n", "<leader>cf", "<cmd>TroubleToggle quickfix<cr>")
		map("n", "<leader>cr", "<cmd>TroubleToggle lsp_references<cr>")
		map("n", "<leader>ci", "<cmd>TroubleToggle lsp_implementations<cr>")
		map("n", "<leader>cw", "<cmd>TroubleToggle workspace_diagnostics<cr>")
		map("n", "<leader>cd", "<cmd>TroubleToggle document_diagnostics<cr>")
		map("n", "<leader>ca", "<cmd>TroubleToggle document_diagnostics<cr>")
		map("n", "<C-k>", "<C-u>zz")
	end)
	-- }}}

	lsp.ensure_installed(my_lsp_servers)
	lsp.setup()

	-- config cmp {{{
	local cmp = require("cmp")
	local cmp_config = lsp.defaults.cmp_config({
		mapping = cmp.mapping.preset.insert({
			["<C-k>"] = cmp.mapping.select_prev_item(),
			["<C-j>"] = cmp.mapping(function()
				if cmp.get_selected_entry() == nil then
					cmp.select_next_item()
					cmp.select_next_item()
				else
					cmp.select_next_item()
				end
			end),
			["<C-u>"] = cmp.mapping.scroll_docs(-4),
			["<C-d>"] = cmp.mapping.scroll_docs(4),
			["<C-Space>"] = cmp.mapping.complete(),
			["<C-e>"] = cmp.mapping.close(),
			["<Tab>"] = cmp.mapping(function(fallback)
				if cmp.visible() then
					cmp.confirm({
						behavior = cmp.ConfirmBehavior.Insert,
						select = true,
					})
				elseif require("luasnip").expand_or_jumpable() then
					require("luasnip").expand_or_jump()
				else
					fallback()
				end
			end),
		}),
	})
	cmp_config["mapping"]["<CR>"] = nil
	cmp.setup(cmp_config)
	-- }}}

	vim.diagnostic.config({
		virtual_text = true,
		signs = false,
	})
end
