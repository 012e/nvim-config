-- vim:fileencoding=utf-8:foldmethod=marker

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
		cache = { enabled = true },
	},
}

-- Setup plugins
require("lazy").setup({
	-- ui {{{
	{ "lewis6991/gitsigns.nvim", config = { signcolumn = false, numhl = true } },
	{ "stevearc/dressing.nvim", config = myconf("dressing") },
	{
		"nvim-lualine/lualine.nvim",
		config = myconf("lualine"),
		dependencies = { "nvim-tree/nvim-web-devicons" },
	},
	{ "folke/trouble.nvim", lazy = "VeryLazy" }, -- better looking lsp popups
	{
		"lukas-reineke/indent-blankline.nvim",
		lazy = "VeryLazy",
		dependencies = { "nvim-treesitter/nvim-treesitter" },
	},
	{
		"kevinhwang91/nvim-hlslens",
		event = "VeryLazy",
		config = myconf("nvim-hlslens"),
	},
	-- }}}

	-- debugging {{{
	{
		"mfussenegger/nvim-dap",
		-- config = myconf("dapconfig"),
	},
	{
		"rcarriga/nvim-dap-ui",
		dependencies = "mfussenegger/nvim-dap",
	},
	-- }}}

	-- movement {{{
	{ "ThePrimeagen/harpoon", lazy = "VeryLazy" },
	{ "ggandor/leap.nvim", config = myconf("leap") },
	-- }}}

	-- misc {{{
	{ "alaviss/nim.nvim", ft = "nim" },
	{ "andymass/vim-matchup", lazy = true },
	{ "tpope/vim-repeat", lazy = true },
	{ "junegunn/vim-easy-align", cmd = "EasyAlign" },
	{ "simrat39/symbols-outline.nvim", config = {} },
	{ "mbbill/undotree", cmd = "UndotreeToggle" },
	{ "luukvbaal/stabilize.nvim", lazy = "VeryLazy", config = {} },
	{
		"mrjones2014/smart-splits.nvim",
		cmd = { "SmartCursorMoveRight", "SmartCursorMoveLeft", "SmartCursorMoveUp", "SmartCursorMoveDown" },
		config = { silent = true, tmux_integration = false },
	},
	-- }}}

	-- telescope {{{
	-- {
	-- 	"danielfalk/smart-open.nvim",
	-- 	config = function()
	-- 		require("telescope").load_extension("smart_open")
	-- 	end,
	-- 	dependencies = {
	-- 		"kkharji/sqlite.lua",
	-- 		"nvim-telescope/telescope.nvim",
	-- 		"nvim-telescope/telescope-fzy-native.nvim",
	-- 	},
	-- },
	{
		"nvim-telescope/telescope.nvim",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
			-- { "nvim-telescope/telescope-fzy-native.nvim" },
		},
		config = myconf("telescope"),
	},
	-- }}}

	-- core feats {{{
	{ "mhartington/formatter.nvim", config = myconf("formatter") },
	{
		"nvim-treesitter/nvim-treesitter",
		dependencies = "nvim-treesitter/nvim-treesitter-textobjects",
		config = myconf("treesitter"),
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
	{ "kylechui/nvim-surround", event = "BufEnter", config = {} },
	{ "numToStr/Comment.nvim", lazy = "BufEnter", config = {} },
	{ "windwp/nvim-autopairs", event = "InsertEnter", config = myconf("autopairs") },
	-- }}}

	-- lsp {{{
	-- {
	--   "ray-x/lsp_signature.nvim",
	--   event = "VeryLazy",
	--   opts = {},
	--   config = myconf("lsp_signature")
	-- },
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = "williamboman/mason.nvim",
		config = myconf("mason-lspconfig"),
	},
	{ -- lsp setup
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
	-- }}}

	-- themes {{{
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
		config = setup_theme("tokyonight-night"),
	},
	{
		"catppuccin/nvim",
		name = "catppuccin",
		-- enable = false,
		priority = 100,
		config = myconf("catppuccin"),
	},
	-- }}}
}, lazy_opts)

-- Special config initializations
myconf("dapconfig")()
-- can't config indent blankline with `config = function() do_something() end`
myconf("indent-blankline")()
