return function()
  local my_lsp_servers = {
    "cssls",
    "elixirls",
    "gopls",
    "gopls",
    "html",
    "lua_ls",
    "pyright",
    "rust_analyzer",
    "rust_analyzer",
    "tsserver",
    "tailwindcss",
  }

  local lsp = require("lsp-zero")
  lsp.preset("recommended")
  lsp.nvim_workspace()

  lsp.set_preferences({
    sign_icons = {},
  })

  -- Remap lsp keys {{{
  lsp.on_attach(function(client, bufnr)
    local map = function(mode, lhs, rhs)
      local opts = { remap = false, buffer = bufnr }
      vim.keymap.set(mode, lhs, rhs, opts)
    end

    map({ "n", "i" }, "<C-f>", vim.diagnostic.open_float)
    map({ "n", "i" }, "<C-'>", vim.lsp.buf.signature_help)
    map("n", "<leader>cq", "<cmd>TroubleToggle quickfix<cr>")
    map("n", "<leader>cr", "<cmd>TroubleToggle lsp_references<cr>")
    map("n", "<leader>ci", "<cmd>TroubleToggle lsp_implementations<cr>")
    map("n", "<leader>cw", "<cmd>TroubleToggle workspace_diagnostics<cr>")
    map("n", "<leader>cd", "<cmd>TroubleToggle document_diagnostics<cr>")
    map("n", "<M-CR>", "<cmd>lua vim.lsp.buf.code_action()<cr>")
    map("n", "<C-k>", "<C-u>zz")

    map("n", "<F14>", vim.diagnostic.goto_prev)
    map("n", "<F2>", vim.diagnostic.goto_next)
    map("n", "<F54>", vim.lsp.buf.rename)
  end)
  -- }}}

  lsp.ensure_installed(my_lsp_servers)
  lsp.setup()

  -- config cmp {{{
  local cmp = require("cmp")
  local cmp_config = lsp.defaults.cmp_config({
    mapping = cmp.mapping.preset.insert({
      ["<M-k>"] = cmp.mapping.scroll_docs(-4),
      ["<M-j>"] = cmp.mapping.scroll_docs(4),
      ["<C-k>"] = cmp.mapping.select_prev_item(),
      ["<C-j>"] = cmp.mapping(function()
        if cmp.get_selected_entry() == nil then
          cmp.select_next_item()
          cmp.select_next_item()
        else
          cmp.select_next_item()
        end
      end),
      ["<C-u>"] = cmp.mapping.scroll_docs(-4),
      ["<C-d>"] = cmp.mapping.scroll_docs(4),
      ["<C-Space>"] = cmp.mapping.complete(),
      ["<C-e>"] = cmp.mapping.close(),
      ["<Tab>"] = cmp.mapping(function(fallback)
        if cmp.visible() then
          cmp.confirm({
            behavior = cmp.ConfirmBehavior.Insert,
            select = true,
          })
        elseif require("luasnip").expand_or_jumpable() then
          require("luasnip").expand_or_jump()
        else
          fallback()
        end
      end),
    }),
    experimental = {
      ghost_text = true,
    },
    sources = {
      { name = "nvim_lsp" },
      { name = "buffer" },
      { name = "luasnip" },
      { name = "codeium" },
    },
  })
  cmp_config.formatting = {
    format = require("tailwindcss-colorizer-cmp").formatter
  }
  cmp_config["mapping"]["<CR>"] = nil
  require("luasnip.loaders.from_vscode").lazy_load()
  cmp.setup(cmp_config)
  -- }}}

  vim.diagnostic.config({
    virtual_text = true,
    -- signs = false,
  })
end
