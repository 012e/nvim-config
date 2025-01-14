return function()
	local lspconfig = require("lspconfig")
	local lsps = {
		"angularls",
		"cssls",
		"elixirls",
		"emmet_language_server",
		"gopls",
		"html",
		"lua_ls",
		"rust_analyzer",
		"tailwindcss",
		"ts_ls",
		"zls",
		"ruff",
		"svelte",
		"basedpyright",
		"biome",
		"prismals",
	}

	local lang_utils = {
		"black",
		"goimports",
	}

	require("mason").setup({
		ensure_installed = lang_utils,
	})

	require("mason-lspconfig").setup({
		ensure_installed = lsps,
	})

	for i, lsp in ipairs(lsps) do
		local capabilities = require("blink.cmp").get_lsp_capabilities()
		local config = {
			capabilities = capabilities,
		}
		lspconfig[lsp].setup(config)
	end

	require("blink.cmp").setup({
		keymap = { preset = "super-tab" },

		appearance = {
			-- Sets the fallback highlight groups to nvim-cmp's highlight groups
			-- Useful for when your theme doesn't support blink.cmp
			-- Will be removed in a future release
			use_nvim_cmp_as_default = true,
			-- Set to 'mono' for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
			-- Adjusts spacing to ensure icons are aligned
			nerd_font_variant = "mono",
		},
		signature = { enabled = true },

		-- Default list of enabled providers defined so that you can extend it
		-- elsewhere in your config, without redefining it, due to `opts_extend`
		sources = {
			default = { "lsp", "path", "snippets", "buffer" },
		},
		completion = {
			menu = {
				auto_show = function(ctx)
					return ctx.mode ~= "cmdline"
				end,
			},
		},
	})
end
