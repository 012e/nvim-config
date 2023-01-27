local function myconf(plugin)
	return require("huy/plugins/" .. plugin)
end

local function setup_theme(theme)
	return function()
		vim.cmd("colorscheme " .. theme)
	end
end

local lazy_opts = {
	defaults = {},
	performance = {
		cache = {
			enabled = true,
		},
	},
}

-- Setup plugins {
require("lazy").setup({
	"ThePrimeagen/harpoon",
	{ "andymass/vim-matchup", lazy = true },
	{ "numToStr/Comment.nvim", lazy = "BufEnter", config = {} },
	{ "tpope/vim-repeat", lazy = true },
	{ "junegunn/vim-easy-align", cmd = "EasyAlign" },
	{ "simrat39/symbols-outline.nvim", config = {} },
	{ "mbbill/undotree", cmd = "UndotreeToggle" },
	{ "luukvbaal/stabilize.nvim", lazy = "VeryLazy", config = {} },
	{ "j-hui/fidget.nvim", config = {} },
	{ "kylechui/nvim-surround", event = "InsertEnter", config = {} },
	{ "windwp/nvim-autopairs", event = "InsertEnter", config = myconf("autopairs") },
	-- {
	-- 	"ggandor/leap.nvim",
	-- 	config = function()
	-- 		require("leap").add_default_mappings()
	-- 	end,
	-- },
	{
		"nvim-treesitter/nvim-treesitter",
		dependencies = "nvim-treesitter/nvim-treesitter-textobjects",
		config = myconf("treesitter"),
	},
	{
		"danielfalk/smart-open.nvim",
		lazy = true,
		config = function()
			require("telescope").load_extension("smart_open")
		end,
		dependencies = {
			"kkharji/sqlite.lua",
			"nvim-telescope/telescope.nvim",
			"nvim-telescope/telescope-fzy-native.nvim",
		},
	},
	{
		"folke/which-key.nvim",
		config = function()
			vim.o.timeout = true
			vim.o.timeoutlen = 300
			require("which-key").setup({})
		end,
	},
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			-- { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			{ "nvim-telescope/telescope-fzy-native.nvim" },
		},
		config = myconf("telescope"),
	},
	{
		"mrjones2014/smart-splits.nvim",
		cmd = { "SmartCursorMoveRight", "SmartCursorMoveLeft" },
		config = { silent = true, tmux_integration = false },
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
	},
	{
		"kevinhwang91/nvim-hlslens",
		event = "VeryLazy",
		config = function()
			require("hlslens").setup({ nearest_only = true })

			local kopts = { noremap = true, silent = true }

			vim.api.nvim_set_keymap(
				"n",
				"n",
				[[<Cmd>execute('normal! ' . v:count1 . 'n')<CR><Cmd>lua require('hlslens').start()<CR>zz]],
				kopts
			)
			vim.api.nvim_set_keymap(
				"n",
				"N",
				[[<Cmd>execute('normal! ' . v:count1 . 'N')<CR><Cmd>lua require('hlslens').start()<CR>zz]],
				kopts
			)
			vim.api.nvim_set_keymap("n", "*", [[*<Cmd>lua require('hlslens').start()<CR>zz]], kopts)
			vim.api.nvim_set_keymap("n", "#", [[#<Cmd>lua require('hlslens').start()<CR>zz]], kopts)
			vim.api.nvim_set_keymap("n", "g*", [[g*<Cmd>lua require('hlslens').start()<CR>zz]], kopts)
			vim.api.nvim_set_keymap("n", "g#", [[g#<Cmd>lua require('hlslens').start()<CR>zz]], kopts)

			vim.api.nvim_set_keymap("n", "<Leader>l", "<Cmd>noh<CR>", kopts)
		end,
	},
	{
		"jose-elias-alvarez/null-ls.nvim",
		config = myconf("null-ls"),
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		lazy = "VeryLazy",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		setup = myconf("indent-blankline"),
	},
	{
		"lewis6991/gitsigns.nvim",
		config = { signcolumn = false, numhl = true },
	},
	{
		"VonHeikemen/lsp-zero.nvim",
		dependencies = {
			-- LSP Support
			"neovim/nvim-lspconfig",
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",

			-- Autocompletion
			"hrsh7th/nvim-cmp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"saadparwaiz1/cmp_luasnip",
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-nvim-lua",

			"L3MON4D3/LuaSnip",
			"rafamadriz/friendly-snippets",
		},
		config = myconf("lsp-zero"),
	},
	{
		"filipdutescu/renamer.nvim",
		lazy = "VeryLazy",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = {},
	},
	{
		"nvim-lualine/lualine.nvim",
		enabled = false,
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = myconf("lualine"),
	},
	-- themes {{{
	{
		"ellisonleao/gruvbox.nvim",
		-- enabled = false,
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
		config = setup_theme("tokyonight-night"),
	},
	-- }}}
}, lazy_opts)
-- }
