local run_shell = require("huy-utils/run_shell")

M = {}

function M.get_git_root()
	return run_shell.get_stdout_sync("git rev-parse --show-toplevel", true)
end

function M.in_git_repo()
	return (run_shell.get_exit_code_sync("git rev-parse --is-inside-work-tree") == 0)
end

function M.run_shell_here(cmd, arguments)
	run_shell.run(cmd, arguments, M.get_git_root())
end

return M
