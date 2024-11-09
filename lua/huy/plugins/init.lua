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
  { "brenoprata10/nvim-highlight-colors",  config = {} }, -- highlight colors
  { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} },
  {
    "j-hui/fidget.nvim",
    config = {
      notification = { window = { winblend = 0 } }
    }
  },
  { "lewis6991/gitsigns.nvim", config = { signcolumn = false, numhl = true } },
  {
    "akinsho/bufferline.nvim",
    dependencies = { "catppuccin/nvim" },
    config = myconf("bufferline"),
  },
  { "folke/trouble.nvim",      cmd = "Trouble",                              config = {} }, -- better looking lsp popups
  {
    "kevinhwang91/nvim-hlslens",
    event = "VeryLazy",
    config = myconf("nvim-hlslens"),
  },

  { "ThePrimeagen/harpoon",     lazy = "VeryLazy" },

  {
    'stevearc/oil.nvim',
    config = myconf("oil"),
    cmd = "Oil",
    dependencies = { "nvim-tree/nvim-web-devicons" },
  },

  -- misc {{{
  { "alaviss/nim.nvim",         ft = "nim" },
  { "andymass/vim-matchup",     lazy = true },
  { "tpope/vim-repeat",         lazy = true },
  { "junegunn/vim-easy-align",  cmd = "EasyAlign" },
  { "mbbill/undotree",          cmd = "UndotreeToggle" },
  { "luukvbaal/stabilize.nvim", lazy = "VeryLazy",     config = {} },
  {
    "mrjones2014/smart-splits.nvim",
    cmd = { "SmartCursorMoveRight", "SmartCursorMoveLeft", "SmartCursorMoveUp", "SmartCursorMoveDown" },
    config = { silent = true, tmux_integration = false },
  },
  -- }}}
  { "zbirenbaum/copilot.lua", config = { suggestion = { auto_trigger = true } } },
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
    cmd = { "Neogit" },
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
  {
    "antosha417/nvim-lsp-file-operations",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-neo-tree/neo-tree.nvim",
    },
    config = function()
      require("lsp-file-operations").setup()
    end,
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
      "hrsh7th/cmp-path",

      "L3MON4D3/LuaSnip",
      "rafamadriz/friendly-snippets",
      "onsails/lspkind.nvim",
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
