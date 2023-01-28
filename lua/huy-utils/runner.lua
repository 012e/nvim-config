local utils = require("huy-utils")
local git = require("huy-utils/git")
local run_shell = require("huy-utils/run_shell")

local M = {}

local function is_good(target)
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
	vim.ui.input({ prompt = "Autorun command for this filetype (" .. utils.get_filetype() .. ")? " }, function(cmd)
		if not_blank(cmd) then
			vim.g.autorun_cmd = cmd
		else
			print("The input is blank! The command is not changed.")
		end
	end)
end

function M.update_autorun_cmd_silent()
	vim.ui.input({ prompt = "Run commands silently? " }, function(input)
		if is_good(input) then
			vim.g.autorun_cmd_silent = true
		end
	end)
end

function M.run()
	local run_cmd = vim.g.autorun_cmd

	local cmd = { run_cmd } -- create for later modification
	if vim.g.autorun_cmd_silent then
		table.insert(cmd, "--silent")
		print("ran command silently")
	end

	if run_cmd ~= nil then
		if git.in_git_repo() then
			git.run_shell_in_root("popupcmd", cmd)
		else
			run_shell.just_run("popupcmd", cmd)
		end
	else
		print("no command yet")
	end
end

return M
