local utils = require("huy-utils")
local git = require("huy-utils/git")
local run_shell = require("huy-utils/run_shell")

local M = {}

local function is_positive(target)
	return target == "true"
		or target == true
		or target == 1
		or target == "1"
		or target == "y"
		or target == "yes"
		or target == "\n"
		or target == ""
end

local function not_blank(target)
	return target ~= "\n" and target ~= ""
end

function M.update_autorun_cmd()
	utils.just_input(
		{ prompt = " Autorun command for this filetype (" .. utils.get_filetype() .. ")? ", default = vim.g.autorun_cmd },
		function(cmd)
			if not_blank(cmd) then
				vim.g.autorun_cmd = cmd
				print("updated new autorun command")
			else
				print("the input is blank, the autorun cmd is not changed.")
			end
		end
	)
end

function M.update_autorun_cmd_silent()
	utils.just_input({ prompt = " Run commands silently (Y/n)? ", default = vim.g.autorun_cmd_silent }, function(input)
		if is_positive(input) then
			vim.g.autorun_cmd_silent = true
		end
	end)
end

function M.run()
	local run_cmd = vim.g.autorun_cmd
	if run_cmd == nil then
		print("no command yet")
		return
	end

	local cmd = { run_cmd } -- create for later modification
	if vim.g.autorun_cmd_silent then
		table.insert(cmd, "--silent")
		print("ran command silently")
	end

	if git.in_git_repo() then
		git.run_shell_in_root("popupcmd", cmd)
	else
		run_shell.just_run("popupcmd", cmd)
	end
end

return M
