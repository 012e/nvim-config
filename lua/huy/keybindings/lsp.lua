local u = require("huy.keybindings.utils")

local function pos_equal(p1, p2)
	local r1, c1 = unpack(p1)
	local r2, c2 = unpack(p2)
	return r1 == r2 and c1 == c2
end

local function goto_error_then_hint()
	local pos = vim.api.nvim_win_get_cursor(0)
	vim.diagnostic.goto_next({ severity = vim.diagnostic.severity.ERROR, wrap = true })
	local pos2 = vim.api.nvim_win_get_cursor(0)
	if pos_equal(pos, pos2) then
		vim.diagnostic.goto_next({ wrap = true })
	end
end

local function goto_previous_error_then_hint()
	local pos = vim.api.nvim_win_get_cursor(0)
	vim.diagnostic.goto_prev({ severity = vim.diagnostic.severity.ERROR, wrap = true })
	local pos2 = vim.api.nvim_win_get_cursor(0)
	if pos_equal(pos, pos2) then
		vim.diagnostic.goto_prev({ wrap = true })
	end
end

u.any("<C-.>", vim.lsp.buf.code_action)
u.any("<M-CR>", vim.lsp.buf.code_action)
u.n("[e", goto_previous_error_then_hint)
u.n("]e", goto_error_then_hint)

u.any("<C-f>", vim.diagnostic.open_float)
u.any("<S-Nul>", vim.lsp.buf.signature_help)
u.n("gi", vim.lsp.buf.implementation, { desc = "Go to implementation" })

u.nl("cq", "<cmd>TroubleToggle quickfix<cr>")
u.nl("cr", "<cmd>TroubleToggle lsp_references<cr>")
u.nl("ci", "<cmd>TroubleToggle lsp_implementations<cr>")
u.nl("cw", "<cmd>TroubleToggle workspace_diagnostics<cr>")
u.nl("cd", "<cmd>TroubleToggle document_diagnostics<cr>")
u.any("<M-6>", "<cmd>Trouble diagnostics toggle<cr>")

u.n("gd", vim.lsp.buf.definition)

u.any("<C-r><C-r>", vim.lsp.buf.rename)
