local function merge(t1, t2)
	local result = {}

	-- Copy all key-value pairs from the first table
	for k, v in pairs(t1) do
		result[k] = v
	end

	-- Copy all key-value pairs from the second table
	-- This will overwrite any keys from t1 if they also exist in t2
	for k, v in pairs(t2) do
		result[k] = v
	end

	return result
end

return function()
	local lspconfig = vim.lsp.config
	local ensure_installed_lsps = {
		"tsc",
		"tsp_server",
		"cssls",
		"elixirls",
		"jsonls",
		"emmet_language_server",
		"gopls",
		"html",
		"lua_ls",
		"rust_analyzer",
		"tailwindcss",
		"zls",
		"ruff",
		"svelte",
		"pyrefly",
		"biome",
		"prismals",
		"mdx_analyzer",
		"astro",
		-- "denols",
		"phpactor",
	}

	local lsp_names = merge(ensure_installed_lsps, {
		"mdx_analyzer",
	})

	local lang_utils = {
		"black",
		"goimports",
	}

	for _, lsp in ipairs(lsp_names) do
		local capabilities = require("blink.cmp").get_lsp_capabilities()
		local config = {
			capabilities = capabilities,
		}
		vim.lsp.config(lsp, config)
		vim.lsp.enable(lsp)
		-- if lsp == "emmet_language_server" then
		-- 	-- what the fuck
		-- 	local filetypes = lspconfig.emmet_language_server.config_def.default_config.filetypes or {}
		-- 	table.insert(filetypes, "astro")
		-- 	config["filetypes"] = filetypes
		-- end
	end

	-- kmp-lsp: Kotlin / Java / Swift (https://github.com/Hessesian/kmp-lsp)
	-- Binary installed to ~/.local/bin via the project's install.sh
	vim.lsp.config("kmp_lsp", {
		cmd = { "kmp-lsp" },
		filetypes = { "kotlin", "java", "swift" },
		root_markers = {
			"settings.gradle.kts",
			"settings.gradle",
			"build.gradle.kts",
			"build.gradle",
			"pom.xml",
			"Package.swift",
			".git",
		},
		capabilities = require("blink.cmp").get_lsp_capabilities(),
	})
	vim.lsp.enable("kmp_lsp")

	lspconfig.basedpyright = {
		settings = {
			basedpyright = {
				analysis = {
					-- ignore = { "*" },
					typeCheckingMode = "standard",
					diagnosticMode = "openFilesOnly",
					useLibraryCodeForTypes = true,
				},
			},
			python = {
				analysis = {
					ignore = { "*" },
				},
			},
		},
	}

	require("luasnip.loaders.from_vscode").lazy_load()

	require("blink.cmp").setup({
		appearance = {
			-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
			-- Adjusts spacing to ensure icons are aligned
			nerd_font_variant = "normal",
		},
		completion = {
			menu = {
				draw = {
					-- We don't need label_description now because label and label_description are already
					-- combined together in label by colorful-menu.nvim.
					columns = { { "kind_icon" }, { "label", gap = 1 } },
					components = {
						label = {
							text = function(ctx)
								return require("colorful-menu").blink_components_text(ctx)
							end,
							highlight = function(ctx)
								return require("colorful-menu").blink_components_highlight(ctx)
							end,
						},
					},
				},
			},
		},
		fuzzy = {
			sorts = {
				"exact",
				-- defaults
				"score",
				"sort_text",
			},
		},
		snippets = { preset = "luasnip" },
		sources = {
			default = {
				"lsp",
				"path",
				"snippets",
				"buffer",
				-- "copilot"
			},
			providers = {
				-- copilot = {
				-- 	name = "copilot",
				-- 	module = "blink-copilot",
				-- 	score_offset = 100,
				-- 	async = true,
				-- },
			},
		},
		keymap = {
			["<Tab>"] = {
				function(cmp)
					if cmp.snippet_active() then
						return cmp.accept()
					else
						return cmp.select_and_accept()
					end
				end,
				"snippet_forward",
				"fallback",
			},
		},
	})

	require("mason").setup({
		ensure_installed = lang_utils,
	})

	require("mason-lspconfig").setup({
		ensure_installed = ensure_installed_lsps,
		automatic_enable = false,
	})
end
