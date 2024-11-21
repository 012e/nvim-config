return function()
  local lsp = require("lsp-zero")

  local lsps = {
    "angularls",
    "cssls",
    "elixirls",
    "emmet_language_server",
    "gopls",
    "html",
    "lua_ls",
    "rust_analyzer",
    "tailwindcss",
    "tsserver",
    "zls",
    "ruff",
    "basedpyright",
  }

  local lang_utils = {
    "black",
    "goimports",
  }

  require("mason").setup({
    ensure_installed = lang_utils,
  })
  require('mason-lspconfig').setup({
    ensure_installed = lsps,
    handlers = {
      lua_ls = function()
        local lua_opts = lsp.nvim_lua_ls()
        require('lspconfig').lua_ls.setup(lua_opts)
      end,
      basedpyright = function()
        require("lspconfig").basedpyright.setup {
          settings = {
            basedpyright = {
              analysis = {
                typeCheckingMode = "standard", -- off, basic, standard, strict, all
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                autoImportCompletions = true,
                diagnosticsMode = "openFilesOnly", -- workspace, openFilesOnly
                diagnosticSeverityOverrides = {
                  reportUnknownMemberType = false,
                  reportUnknownArgumentType = false,
                  -- reportUnusedClass = "warning",
                  -- reportUnusedFunction = "warning",
                  reportUndefinedVariable = false, -- ruff handles this with F822
                },
              },
            }
          }
        }
      end,
      rust_analyzer = function()
        require('lspconfig').rust_analyzer.setup {
          settings = {
            ['rust-analyzer'] = {
              diagnostics = {
                enable = true,
              }
            }
          }
        }
      end,
      -- TODO: remove when upstream fix this
      function(server_name) -- default handler (optional)
        -- https://github.com/neovim/nvim-lspconfig/pull/3232
        if server_name == "tsserver" then
          server_name = "ts_ls"
        else
          lsp.default_setup(server_name)
        end
        local capabilities = require("cmp_nvim_lsp").default_capabilities()
        require("lspconfig")[server_name].setup({
          capabilities = capabilities,
        })
      end
    }
  })

  lsp.preset("recommended")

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
    map("n", "gd", vim.lsp.buf.definition)
    map({ "n", "v", "i" }, "<M-CR>", vim.lsp.buf.code_action)
    map("v", "<M-CR>", vim.lsp.buf.code_action)
    map("n", "<C-k>", "<C-u>zz")
    map("n", "[e", vim.diagnostic.goto_prev)
    map("n", "]e", vim.diagnostic.goto_next)

    map("n", "<F14>", vim.diagnostic.goto_prev)
    map("n", "<F2>", vim.diagnostic.goto_next)
    map("n", "<F18>", vim.lsp.buf.rename)
  end)
  -- }}}

  lsp.setup()

  -- config cmp {{{
  local cmp = require("cmp")
  local cmp_config = lsp.defaults.cmp_config({
    formatting = {
      format = function(entry, item)
        local color_item = require("nvim-highlight-colors").format(entry, { kind = item.kind })
        item = require("lspkind").cmp_format({
          mode = 'symbol_text',
        })(entry, item)
        if color_item.abbr_hl_group then
          item.kind_hl_group = color_item.abbr_hl_group
          item.kind = color_item.abbr
        end
        return item
      end
    },
    mapping = cmp.mapping.preset.insert({
      ["<M-k>"] = cmp.mapping.scroll_docs(-4),
      ["<M-j>"] = cmp.mapping.scroll_docs(4),
      ["<C-p>"] = cmp.mapping.select_prev_item(),
      ["<C-n>"] = cmp.mapping(function()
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
      { name = "path" }
    },
  })
  cmp_config["mapping"]["<CR>"] = nil
  require("luasnip.loaders.from_vscode").lazy_load()
  require("luasnip.loaders.from_snipmate").load({ path = { "snippets" } })
  cmp.setup(cmp_config)
  -- }}}

  vim.diagnostic.config({
    virtual_text = true,
    -- signs = false,
  })
end
