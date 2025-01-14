local u = require("huy.keybindings.utils")

u.any("<C-.>", vim.lsp.buf.code_action)
u.any("<M-CR>", vim.lsp.buf.code_action)
u.n("[e", vim.diagnostic.goto_prev)
u.n("]e", vim.diagnostic.goto_next)

u.any("<C-f>", vim.diagnostic.open_float)
u.any("<S-Nul>", vim.lsp.buf.signature_help)

u.nl("cq", "<cmd>TroubleToggle quickfix<cr>")
u.nl("cr", "<cmd>TroubleToggle lsp_references<cr>")
u.nl("ci", "<cmd>TroubleToggle lsp_implementations<cr>")
u.nl("cw", "<cmd>TroubleToggle workspace_diagnostics<cr>")
u.nl("cd", "<cmd>TroubleToggle document_diagnostics<cr>")

u.n("gd", vim.lsp.buf.definition)

u.any("<C-r><C-r>", vim.lsp.buf.rename)
