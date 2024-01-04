return function()
  require("catppuccin").setup({
    flavour = "mocha",
    -- transparent_background = true,
    show_end_of_buffer = false,
    integrations = {
      dap = {
        enabled = true,
        enable_ui = true, -- enable nvim-dap-ui
      },
      indent_blankline = {
        enabled = true,
        scope_color = "", -- catppuccin color (eg. `lavender`) Default: text
        colored_indent_levels = false,
      },
      fidget = true,
      gitsigns = true,
      harpoon = true,
      leap = true,
      lsp_trouble = true,
      markdown = true,
      mason = true,
      neotree = true,
      treesitter = true,
      treesitter_context = true,
      telescope = {
        enabled = true,
        -- style = "nvchad"
      },
      cmp = true,
      native_lsp = {
        enabled = true,
      },
    },
  })
  vim.cmd("colorscheme catppuccin")
end
