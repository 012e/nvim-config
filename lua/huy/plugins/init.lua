local function myconf(plugin)
  return require("huy.plugins." .. plugin)
end

local function setup_theme(theme)
  return function()
    vim.cmd("colorscheme " .. theme)
  end
end

local lazy_opts = {
  defaults = {
  },
  performance = {
    cache = { enabled = true },
  },
}

-- Setup plugins
require("lazy").setup({
  { "012e/nvimrc",            config = {} },
  { "windwp/nvim-ts-autotag", config = {} },
  {
    "dfendr/clipboard-image.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = myconf("clipboard-image")
  },
  { "nvim-lua/plenary.nvim",               lazy = false },
  -- ui {{{
  -- { "HiPhish/rainbow-delimiters.nvim" },
  -- {
  --   "roobert/tailwindcss-colorizer-cmp.nvim",
  --   config = function()
  --     require("tailwindcss-colorizer-cmp").setup({
  --       color_square_width = 2,
  --     })
  --     require("cmp").config.formatting = {
  --       format = require("tailwindcss-colorizer-cmp").formatter
  --     }
  --   end
  -- },
  -- {
  --   "NvChad/nvim-colorizer.lua",
  --   config = function()
  --     require("colorizer").setup({
  --       user_default_options = { tailwind = true } })
  --   end
  -- },
  { "hrsh7th/cmp-path" },
  { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },
  {
    "j-hui/fidget.nvim",
    opts = {
      notification = { window = { winblend = 0 } }
    }
  },
  { "lewis6991/gitsigns.nvim", config = { signcolumn = false, numhl = true } },
  {
    "akinsho/bufferline.nvim",
    dependencies = { "catppuccin/nvim" },
    config = myconf("bufferline"),
  },
  { "folke/trouble.nvim" }, -- better looking lsp popups
  {
    "kevinhwang91/nvim-hlslens",
    event = "VeryLazy",
    config = myconf("nvim-hlslens"),
  },
  -- {
  --   "Bekaboo/dropbar.nvim",
  --   dependencies = {
  --     "nvim-telescope/telescope-fzf-native.nvim",
  --   },
  -- },
  -- }}}

  -- movement {{{
  { "ThePrimeagen/harpoon",          lazy = "VeryLazy" },
  -- }}}

  -- misc {{{
  -- { "kevinhwang91/nvim-ibus-sw",     config = {} },
  { "alaviss/nim.nvim",              ft = "nim" },
  { "andymass/vim-matchup",          lazy = true },
  { "tpope/vim-repeat",              lazy = true },
  { "junegunn/vim-easy-align",       cmd = "EasyAlign" },
  { "simrat39/symbols-outline.nvim", config = {} },
  { "mbbill/undotree",               cmd = "UndotreeToggle" },
  { "luukvbaal/stabilize.nvim",      lazy = "VeryLazy",     config = {} },
  {
    "mrjones2014/smart-splits.nvim",
    cmd = { "SmartCursorMoveRight", "SmartCursorMoveLeft", "SmartCursorMoveUp", "SmartCursorMoveDown" },
    config = { silent = true, tmux_integration = false },
  },
  -- }}}
  { "zbirenbaum/copilot.lua", config = { suggestion = { auto_trigger = true } } },
  -- { "012e/nvimrc",            config = {}, },
  { "Asheq/close-buffers.vim" },
  { 'chentoast/marks.nvim',   config = {} },
  { "stevearc/dressing.nvim", config = { select = { enabled = false } } },
  {
    -- "nvim-treesitter/nvim-treesitter-context",
  },
  {
    "NeogitOrg/neogit",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "sindrets/diffview.nvim",

      "nvim-telescope/telescope.nvim",
    },
    config = true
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
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
      -- { "nvim-telescope/telescope-fzy-native.nvim" },
    },
    config = myconf("telescope"),
  },
  { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
  -- }}}

  -- core feats {{{
  -- { "elentok/format-on-save.nvim", config = myconf("format-on-save") },
  { "stevearc/conform.nvim",                    config = myconf("conform"), },
  -- { "mhartington/formatter.nvim", config = myconf("formatter") },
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
  { "kylechui/nvim-surround", event = "BufEnter",    config = {} },
  { "windwp/nvim-autopairs",  event = "InsertEnter", config = myconf("autopairs") },
  -- }}}

  -- lsp {{{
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
require("ibl").setup {
  whitespace = {
    remove_blankline_trail = false,
  },
  scope = { enabled = true, show_start = false, show_end = false },
}

require("plenary.job")
