local function myconf(plugin)
	return require("huy.plugins." .. plugin)
end

local function setup_theme(theme)
	return function()
		vim.cmd("colorscheme " .. theme)
	end
end

local lazy_opts = {
	defaults = {},
	performance = {
		cache = { enabled = true },
	},
}

-- Setup plugins
require("lazy").setup({
	{ "012e/nvimrc", config = {} },
	{ "akinsho/git-conflict.nvim", version = "*", config = { default_mappings = false } },
	{ "windwp/nvim-ts-autotag", config = {} },
	{ "stevearc/resession.nvim", lazy = false, config = myconf("resession") },
	-- { "HiPhish/rainbow-delimiters.nvim" },
	{
		"nemanjamalesija/smart-paste.nvim",
		event = "VeryLazy",
		config = true,
	},
	-- {
	-- 	"nvim-flutter/flutter-tools.nvim",
	-- 	lazy = false,
	-- 	dependencies = {
	-- 		"nvim-lua/plenary.nvim",
	-- 		"stevearc/dressing.nvim", -- optional for vim.ui.select
	-- 	},
	-- 	config = {
	-- 		devlog = {
	-- 			enabled = false,
	-- 		},
	--
	-- 		flutter_path = "/home/huy/fvm/default/bin/flutter",
	-- 		fvm = true,
	-- 	},
	-- },
	{ "yioneko/nvim-vtsls" },
	{
		"dfendr/clipboard-image.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		config = myconf("clipboard-image"),
	},
	{ "nvim-lua/plenary.nvim", lazy = false },
	{ "brenoprata10/nvim-highlight-colors", config = {} }, -- highlight colors
	{ "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },
	{
		"j-hui/fidget.nvim",
		config = {
			notification = { window = { winblend = 0 } },
		},
	},
	{ "neovim/nvim-lspconfig" },
	{ "lewis6991/gitsigns.nvim", config = { signcolumn = false, numhl = true } },
	{
		"akinsho/bufferline.nvim",
		enabled = false, -- replaced by per-split tabs in lua/huy/winbuf.lua
		dependencies = { "catppuccin/nvim" },
		config = myconf("bufferline"),
	},
	-- Per-tab-page buffer lists (bufferline only shows the current tab's buffers)
	{ "tiagovla/scope.nvim", lazy = false, opts = {} },
	{ "folke/trouble.nvim", cmd = "Trouble", config = {} }, -- better looking lsp popups
	{
		"kevinhwang91/nvim-hlslens",
		event = "VeryLazy",
		config = myconf("nvim-hlslens"),
	},

	{
		"kevinhwang91/nvim-bqf",
		ft = "qf",
		dependencies = {
			-- Vim glue for `zf` fzf filtering inside the quickfix window (uses system fzf binary)
			{ "junegunn/fzf", build = function() end },
		},
		config = myconf("nvim-bqf"),
	},

	{ "ThePrimeagen/harpoon", lazy = "VeryLazy" },

	{
		"stevearc/oil.nvim",
		config = myconf("oil"),
		cmd = "Oil",
		dependencies = { "nvim-tree/nvim-web-devicons" },
	},

	-- misc {{{
	{ "alaviss/nim.nvim", ft = "nim" },
	{ "andymass/vim-matchup", lazy = true },
	{ "tpope/vim-repeat", lazy = true },
	{ "junegunn/vim-easy-align", cmd = "EasyAlign" },
	{ "mbbill/undotree", cmd = "UndotreeToggle" },
	{ "luukvbaal/stabilize.nvim", lazy = "VeryLazy", config = {} },
	{
		"mrjones2014/smart-splits.nvim",
		cmd = { "SmartCursorMoveRight", "SmartCursorMoveLeft", "SmartCursorMoveUp", "SmartCursorMoveDown" },
		opts = {}, -- v3: no mux.backend = no multiplexer integration
	},
	-- }}}
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		event = "InsertEnter",
		opts = {
			suggestion = { enabled = false },
			panel = { enabled = false },
			filetypes = {
				markdown = true,
				help = true,
			},
		},
	},
	{ "Asheq/close-buffers.vim" },
	{ "chentoast/marks.nvim", config = {} },
	{ "stevearc/dressing.nvim", config = { select = { enabled = false } } },
	{
		-- "nvim-treesitter/nvim-treesitter-context",
	},
	{
		"ray-x/go.nvim",
		dependencies = { -- optional packages
			"ray-x/guihua.lua",
			"neovim/nvim-lspconfig",
			"nvim-treesitter/nvim-treesitter",
		},
		config = {},
		event = { "CmdlineEnter" },
		ft = { "go", "gomod" },
		build = ':lua require("go.install").update_all_sync()', -- if you need to install/update all binaries
	},
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			-- { "nvim-telescope/telescope-fzy-native.nvim" },
		},
		config = myconf("telescope"),
	},
	{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
	{
		"dmtrKovalenko/fff",
		build = function()
			-- downloads a prebuilt binary or falls back to cargo build
			require("fff.download").download_or_build_binary()
		end,
		lazy = false, -- the plugin lazy-initialises itself
		config = myconf("fff"),
	},
	-- }}}

	-- core feats {{{
	{ "stevearc/conform.nvim", config = myconf("conform") },
	{
		"nvim-treesitter/nvim-treesitter",
		dependencies = "nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",
		config = myconf("treesitter"),
		init = function()
			vim.api.nvim_create_autocmd("FileType", {
				callback = function()
					-- Enable treesitter highlighting and disable regex syntax
					pcall(vim.treesitter.start)
					-- Enable treesitter-based indentation
					vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end,
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
	},
	{
		"nvim-neo-tree/neo-tree.nvim",
		cmd = { "Neotree" },
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons",
			"MunifTanjim/nui.nvim",
		},
		config = myconf("neo-tree"),
		lazy = false,
	},
	{ "kylechui/nvim-surround", event = "BufEnter", config = {} },
	{ "windwp/nvim-autopairs", event = "InsertEnter", config = myconf("autopairs") },
	-- }}}
	{ "https://github.com/tpope/vim-sleuth" },
	{
		"nvim-neo-tree/neo-tree.nvim",
		opts = function(_, opts)
			local function on_move(data)
				Snacks.rename.on_rename_file(data.source, data.destination)
			end
			local events = require("neo-tree.events")
			opts.event_handlers = opts.event_handlers or {}
			vim.list_extend(opts.event_handlers, {
				{ event = events.FILE_MOVED, handler = on_move },
				{ event = events.FILE_RENAMED, handler = on_move },
			})
		end,
	},
	{
		"xzbdmw/colorful-menu.nvim",
		config = function()
			-- You don't need to set these options.
			require("colorful-menu").setup({
				ls = {
					lua_ls = {
						-- Maybe you want to dim arguments a bit.
						arguments_hl = "@comment",
					},
					gopls = {
						-- By default, we render variable/function's type in the right most side,
						-- to make them not to crowd together with the original label.

						-- when true:
						-- foo             *Foo
						-- ast         "go/ast"

						-- when false:
						-- foo *Foo
						-- ast "go/ast"
						align_type_to_right = true,
						-- When true, label for field and variable will format like "foo: Foo"
						-- instead of go's original syntax "foo Foo". If align_type_to_right is
						-- true, this option has no effect.
						add_colon_before_type = false,
						-- See https://github.com/xzbdmw/colorful-menu.nvim/pull/36
						preserve_type_when_truncate = true,
					},
					-- for lsp_config or typescript-tools
					ts_ls = {
						-- false means do not include any extra info,
						-- see https://github.com/xzbdmw/colorful-menu.nvim/issues/42
						extra_info_hl = "@comment",
					},
					vtsls = {
						-- false means do not include any extra info,
						-- see https://github.com/xzbdmw/colorful-menu.nvim/issues/42
						extra_info_hl = "@comment",
					},
					["rust-analyzer"] = {
						-- Such as (as Iterator), (use std::io).
						extra_info_hl = "@comment",
						-- Similar to the same setting of gopls.
						align_type_to_right = true,
						-- See https://github.com/xzbdmw/colorful-menu.nvim/pull/36
						preserve_type_when_truncate = true,
					},
					clangd = {
						-- Such as "From <stdio.h>".
						extra_info_hl = "@comment",
						-- Similar to the same setting of gopls.
						align_type_to_right = true,
						-- the hl group of leading dot of "•std::filesystem::permissions(..)"
						import_dot_hl = "@comment",
						-- See https://github.com/xzbdmw/colorful-menu.nvim/pull/36
						preserve_type_when_truncate = true,
					},
					zls = {
						-- Similar to the same setting of gopls.
						align_type_to_right = true,
					},
					roslyn = {
						extra_info_hl = "@comment",
					},
					dartls = {
						extra_info_hl = "@comment",
					},
					-- The same applies to pyright/pylance
					basedpyright = {
						-- It is usually import path such as "os"
						extra_info_hl = "@comment",
					},
					pylsp = {
						extra_info_hl = "@comment",
						-- Dim the function argument area, which is the main
						-- difference with pyright.
						arguments_hl = "@comment",
					},
					-- If true, try to highlight "not supported" languages.
					fallback = true,
					-- this will be applied to label description for unsupport languages
					fallback_extra_info_hl = "@comment",
				},
				-- If the built-in logic fails to find a suitable highlight group for a label,
				-- this highlight is applied to the label.
				fallback_highlight = "@variable",
				-- If provided, the plugin truncates the final displayed text to
				-- this width (measured in display cells). Any highlights that extend
				-- beyond the truncation point are ignored. When set to a float
				-- between 0 and 1, it'll be treated as percentage of the width of
				-- the window: math.floor(max_width * vim.api.nvim_win_get_width(0))
				-- Default 60.
				max_width = 60,
			})
		end,
	},
	{
		"saghen/blink.cmp",
		config = myconf("lsp"),
		version = "1.*",
		dependencies = {
			"williamboman/mason-lspconfig.nvim",
			"onsails/lspkind.nvim",
			"fang2hou/blink-copilot",
			"williamboman/mason.nvim",
			{
				"L3MON4D3/LuaSnip",
				version = "v2.*",
				dependencies = { "rafamadriz/friendly-snippets" },
			},
		},
		opts_extend = { "sources.default" },
	},
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		config = myconf("snacks"),
	},

	-- themes {{{
	{
		"rebelot/kanagawa.nvim",
		enabled = false,
		priority = 100,
		-- config = myconf("kanagawa"),
	},
	{
		"ellisonleao/gruvbox.nvim",
		enabled = false,
		priority = 100,
		config = setup_theme("gruvbox"),
	},
	{
		"Shatur/neovim-ayu",
		enabled = false,
		priority = 100,
		config = setup_theme("ayu"),
	},
	{
		"folke/tokyonight.nvim",
		enabled = false,
		priority = 100,
		config = setup_theme("tokyonight-storm"),
	},
	{
		"catppuccin/nvim",
		name = "catppuccin",
		enable = true,
		priority = 100,
		config = myconf("catppuccin"),
	},
	-- }}}
}, lazy_opts)

-- Special config initializations
require("ibl").setup({
	whitespace = {
		remove_blankline_trail = false,
	},
	scope = { enabled = true, show_start = false, show_end = false },
})

require("plenary.job")
