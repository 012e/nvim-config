local run_shell = require("huy-utils/run_shell")
local fs = require("huy-utils/fs")

local M = {}

function M.get_git_root()
	return run_shell.get_stdout_sync("git rev-parse --show-toplevel", true)
end

function M.in_git_repo()
	local command = "git rev-parse --is-inside-work-tree > /dev/null 2>&1"
	return run_shell.get_exit_code_sync(command) == 0
end

function M.run_shell_in_root(cmd, arguments)
	run_shell.run(cmd, arguments, M.get_git_root())
end

function M.just_run_shell_in_root(cmd, arguments)
	run_shell.run(cmd, arguments, M.get_git_root())
end

function M.git_root_contains(name)
	return fs.exists(M.get_git_root .. name)
end

return M
