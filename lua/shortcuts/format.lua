local M = {}

---Format file on save, auto select the formatter
function M.enable_format_auto_on_save()
  local augroup_id = vim.api.nvim_create_augroup("FormatOnSave", {})
  vim.api.nvim_create_autocmd({ "BufWritePre" }, {
    pattern = "*",
    callback = function()
      -- require("format-on-save").format()
      -- vim.cmd("Format")
    end,
    group = augroup_id,
  })
end

return M
