-- local utils = require("formatter.utils")
local M = {}

function M.auto_format()
  for _, client in ipairs(vim.lsp.get_clients()) do
    if client.supports_method("textDocument/formatting") then
      vim.lsp.buf.format()
      vim.cmd("write")
      return
    end
  end
  -- else run format write command from formatter.nvim
  vim.cmd("Format")
end

function M.format()
  vim.cmd("Format")
end

function M.format_auto_on_save()
  vim.api.nvim_create_autocmd("BufWritePost", {
    callback = M.auto_format
  })
  vim.cmd [[augroup FormatAutogroup
  autocmd!
  autocmd User FormatterPost write
augroup END]]
end

function M.format_on_save()
  vim.api.nvim_create_autocmd("BufWritePost", {
    callback = M.format
  })
  vim.cmd [[augroup FormatAutogroup
  autocmd!
  autocmd User FormatterPost write
augroup END]]
end

return M
