local M = {}

function M.get_file_name()
	return vim.api.nvim_buf_get_name(0)
end

function M.get_filetype()
	return vim.bo.filetype
end

return M
