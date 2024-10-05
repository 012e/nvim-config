require("styling.use_tab")
vim.g.autorun_cmd = "cargo run"
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client.progress then
      client.progress = vim.ringbuf(10000)
      client.progress.pending = {}
    end
  end,
})
