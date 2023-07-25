local git = require("huy-utils.git")

if git.in_git_repo() then
	local run_dir = git.get_git_root()
	local yarn_cmd = "yarn --cwd=" .. run_dir .. " tsc"
	local node_cmd = "node " .. run_dir .. "/dist/index.js"
	vim.g.autorun_cmd = yarn_cmd .. " && " .. node_cmd
end
