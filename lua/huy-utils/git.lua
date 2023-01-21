local run_shell = require("huy-utils/run_shell")

M = {}

local function get_stdout_from_cmd(cmd)
	local f = assert(io.popen(cmd))
	local s = assert(f:read("*a"))
	f:close()
	s = string.gsub(s, "^%s+", "")
	s = string.gsub(s, "%s+$", "")
	s = string.gsub(s, "[\n\r]+", " ")
	return s
end

local function get_exit_code(cmd)
	return os.execute(cmd)
end

local function get_git_root()
	return get_stdout_from_cmd("git rev-parse --show-toplevel")
end

M.get_git_root = get_git_root

M.in_git_repo = function()
	return (get_exit_code("git rev-parse --is-inside-work-tree") == 0)
end

M.git_root_file = function(file_name)
	return get_git_root() .. "/" .. file_name
end

M.run_shell_here = function(cmd, arguments)
	run_shell.run(cmd, arguments, get_git_root())
end

return M
