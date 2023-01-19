local utils = require("utils")

M = {}

M.get_git_root = function()
	return utils.get_stdout_from_cmd("git rev-parse --show-toplevel")
end

M.git_root_file = function(file_name)
	return M.get_git_root() .. "/" .. file_name
end

return M
