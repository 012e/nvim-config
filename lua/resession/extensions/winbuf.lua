-- resession extension: save and restore each split's tab list (lua/huy/winbuf.lua)
local winbuf = require("huy.winbuf")
local M = {}

M.is_win_supported = function(winid, bufnr)
	return winbuf.is_normal(winid, bufnr) and vim.api.nvim_buf_get_name(bufnr) ~= ""
end

M.save_win = function(winid)
	local tabs = {}
	for _, b in ipairs(winbuf.list(winid)) do
		local path = vim.api.nvim_buf_get_name(b)
		if path ~= "" then
			table.insert(tabs, path)
		end
	end
	return { current = vim.api.nvim_buf_get_name(vim.api.nvim_win_get_buf(winid)), tabs = tabs }
end

M.load_win = function(winid, data)
	local cur = vim.fn.bufadd(data.current)
	vim.bo[cur].buflisted = true
	vim.api.nvim_win_set_buf(winid, cur)
	local list = {}
	for _, path in ipairs(data.tabs or {}) do
		if path == data.current or vim.fn.filereadable(path) == 1 then
			local b = vim.fn.bufadd(path)
			vim.bo[b].buflisted = true
			table.insert(list, b)
		end
	end
	if not vim.tbl_contains(list, cur) then
		table.insert(list, cur)
	end
	vim.w[winid].winbuf_list = list
end

return M
