-- local utils = require("formatter.utils")
local M = {}

function M.auto_format_write()
  for _, client in ipairs(vim.lsp.get_clients()) do
    if client.supports_method("textDocument/formatting") then
      vim.lsp.buf.format()
      vim.cmd("write")
      return
    end
  end
  -- else run format write command from formatter.nvim
  vim.cmd("FormatWrite")
end

function M.auto_format()
  for _, client in ipairs(vim.lsp.get_clients()) do
    if client.supports_method("textDocument/formatting") then
      vim.lsp.buf.format()
      vim.cmd("write")
      return
    end
  end
  -- else run format write command from formatter.nvim
  vim.cmd("FormatLock")
end

function M.format_auto_on_save()
  vim.api.nvim_create_autocmd("BufWritePre", {
    callback = M.auto_format
  })
end

return M
