local git = require("huy-utils.git")

if git.in_git_repo() then
	local run_dir = git.get_git_root()
	local node_cmd = "node " .. run_dir .. "/src/index.js"
	vim.g.autorun_cmd = node_cmd
end
