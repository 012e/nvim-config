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

	-- nvim-treesitter (main) doesn't install parsers by itself and needs the
	-- tree-sitter CLI to build them. On FileType, install whatever is missing
	-- (CLI via mason, then the parser) and start highlighting once ready.
	local ts = require("nvim-treesitter")
	local notify = function(msg, level)
		vim.notify("treesitter: " .. msg, level or vim.log.levels.INFO)
	end

	local function start(buf)
		if vim.api.nvim_buf_is_valid(buf) and pcall(vim.treesitter.start, buf) then
			vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
		end
	end

	local cli_waiters -- callbacks waiting for the CLI install, nil when idle
	local function with_cli(cb)
		if vim.fn.executable("tree-sitter") == 1 then
			return cb()
		end
		if cli_waiters then
			return table.insert(cli_waiters, cb)
		end
		local ok, registry = pcall(require, "mason-registry")
		if not ok then
			return notify("tree-sitter CLI missing and mason unavailable", vim.log.levels.WARN)
		end
		cli_waiters = { cb }
		notify("installing tree-sitter CLI via mason")
		registry.refresh(function()
			registry.get_package("tree-sitter-cli"):install({}, vim.schedule_wrap(function(success, err)
				local waiters = cli_waiters
				cli_waiters = nil
				if not success then
					return notify("tree-sitter CLI install failed: " .. tostring(err), vim.log.levels.ERROR)
				end
				for _, w in ipairs(waiters) do
					w()
				end
			end))
		end)
	end

	local available -- set of languages nvim-treesitter can install
	local pending = {} -- lang -> buffers waiting for that parser
	vim.api.nvim_create_autocmd("FileType", {
		group = vim.api.nvim_create_augroup("_ts_auto_install", { clear = true }),
		callback = function(ev)
			local lang = vim.treesitter.language.get_lang(ev.match)
			if not lang then
				return
			end
			if vim.treesitter.language.add(lang) then
				return start(ev.buf)
			end
			if not available then
				available = {}
				for _, l in ipairs(ts.get_available()) do
					available[l] = true
				end
			end
			if not available[lang] then
				return
			end
			if pending[lang] then
				return table.insert(pending[lang], ev.buf)
			end
			pending[lang] = { ev.buf }
			with_cli(function()
				ts.install({ lang }):await(vim.schedule_wrap(function(err)
					local bufs = pending[lang]
					pending[lang] = nil
					if err then
						return notify("installing " .. lang .. " failed: " .. tostring(err), vim.log.levels.ERROR)
					end
					for _, b in ipairs(bufs) do
						start(b)
					end
				end))
			end)
		end,
	})
end
