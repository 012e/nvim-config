return function()
  require("conform").setup({
    formatters_by_ft = {
      javascript = { "prettierd", "prettier", stop_after_first = true },
      typescript = { "prettierd", "prettier", stop_after_first = true },
      html = { "prettierd", "prettier", stop_after_first = true },
      css = { "prettierd", "prettier", stop_after_first = true },
      scss = { "prettierd", "prettier", stop_after_first = true },
      rust = { "rustfmt", stop_after_first = true },

      python = { "black", stop_after_first = true },
      go = { "goimports", "gofmt", stop_after_first = true }
    },
    format_on_save = {
      quiet = true,
      timeout_ms = 500,
      lsp_fallback = true,
    },
  })
end
