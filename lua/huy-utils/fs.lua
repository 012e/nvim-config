M = {}

-- checks if a file exists
function M.exists(name)
	local f = io.open(name, "r")
	if f ~= nil then
		io.close(f)
		return true
	else
		return false
	end
end

function M.get_file_name()
	return vim.fn.expand('%')
end

return M
