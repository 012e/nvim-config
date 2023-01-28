local M = {}

function M.run()
	local run_cmd = vim.g.autorun_cmd

	local git = require("huy-utils/git")
	local run_shell = require("huy-utils/run_shell")
	if run_cmd ~= nil then
		if git.in_git_repo() then
			git.run_shell_in_root("popupcmd", { run_cmd })
		else
			run_shell.just_run("popupcmd", { run_cmd })
		end
	else
		print("no command yet")
	end
end

return M
