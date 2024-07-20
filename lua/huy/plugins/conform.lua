return function()
  require("conform").setup({
    formatters_by_ft = {
      javascript = { { "prettierd", "prettier" } },
      typescript = { { "prettierd", "prettier" } },
      html = { { "prettierd", "prettier" } },
      css = { { "prettierd", "prettier" } },
      scss = { { "prettierd", "prettier" } },
      rust = { "rustfmt" },

      python = { "black" },
      go = { { "goimports", "gofmt" } }
    },
    format_on_save = {
      quiet = true,
      timeout_ms = 500,
      lsp_fallback = true,
    },
  })
end
