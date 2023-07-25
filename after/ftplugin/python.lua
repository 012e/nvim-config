require("styling/use_4space")
local git = require("huy-utils.git")


if git.in_git_repo() then
	vim.g.autorun_cmd = "python " .. git.get_git_root() .. "/src/main.py"
else
	vim.g.autorun_cmd = "python " .. require("huy-utils.fs").get_file_name()
end
