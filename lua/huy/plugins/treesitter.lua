return function()
	-- When use ctrl + enter inside neovim command history mode, node_incremental
	-- get triggered, so we must disable that keybinding inside command history mode
	vim.api.nvim_create_augroup("_cmd_win", { clear = true })
	vim.api.nvim_create_autocmd("CmdWinEnter", {
		callback = function()
			vim.keymap.del("n", "<CR>", { buffer = true })
		end,
		group = "_cmd_win",
	})

	require("nvim-treesitter").setup({
		sync_install = false,
		auto_install = false,
		highlight = {
			enable = true,
			disable = function(lang, buf) -- disable treesitter if the file is too large
				local max_filesize = 100 * 1024 -- 100 KB
				local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
				if ok and stats and stats.size > max_filesize then
					return true
				end
			end,
			additional_vim_regex_highlighting = false,
		},
		indent = { enable = true, disable = { "ruby" } },
		matchup = { enabled = true },
		incremental_selection = {
			enable = true,
			keymaps = {
				-- init_selection = "<C-W>",
				-- node_incremental = "<C-W>",
				-- -- scope_incremental = "<S-C-W>",
				-- node_decremental = "<C-S-W>",
			},
		},
		textobjects = {
			lsp_interop = {
				enable = true,
				border = "none",
				floating_preview_opts = {},
				peek_definition_code = {
					["<leader>cp"] = "@function.outer",
					["<leader>cP"] = "@class.outer",
				},
			},
			select = {
				enable = true,
				lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
				keymaps = {
					["aa"] = "@parameter.outer",
					["ia"] = "@parameter.inner",
					["af"] = "@function.outer",
					["if"] = "@function.inner",
					["aC"] = "@class.outer",
					["iC"] = "@class.inner",
					["ac"] = "@conditional.outer",
					["ic"] = "@conditional.inner",
					["al"] = "@loop.outer",
					["il"] = "@loop.inner",
				},
			},
			move = {
				enable = true,
				set_jumps = true, -- whether to set jumps in the jumplist
				goto_next_start = {
					["]f"] = "@function.outer",
					["]]"] = "@class.outer",
				},
				goto_next_end = {
					["]M"] = "@function.outer",
					["]["] = "@class.outer",
				},
				goto_previous_start = {
					["[f"] = "@function.outer",
					["[["] = "@class.outer",
				},
				goto_previous_end = {
					["[M"] = "@function.outer",
					["[]"] = "@class.outer",
				},
			},
			swap = {
				enable = true,
				swap_next = {
					["<leader>>"] = "@parameter.inner",
				},
				swap_previous = {
					["<leader><"] = "@parameter.inner",
				},
			},
		},
	})

	-- no-op for parsers that are already installed
	require("nvim-treesitter").install({
		"bash", "css", "diff", "dockerfile", "fish", "gitcommit", "go", "html",
		"java", "javascript", "json", "kotlin", "lua", "markdown", "markdown_inline",
		"python", "query", "regex", "rust", "sql", "toml", "tsx", "typescript",
		"vim", "vimdoc", "xml", "yaml",
	})
end
