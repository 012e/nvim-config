local utils = require("huy-utils")
local git = require("huy-utils/git")
local run_shell = require("huy-utils/run_shell")

local M = {}

local function is_positive(s)
	return s == "true" or s == true or s == 1 or s == "1" or s == "y" or s == "yes" or s == "\n" or s == ""
end

local function not_blank(target)
	return target ~= "\n" and target ~= ""
end

function M.update_autorun_cmd()
	utils.just_input({
		prompt = " Autorun command for this filetype (" .. utils.get_filetype() .. ")? ",
		default = vim.g.autorun_cmd,
	}, function(cmd)
		if not_blank(cmd) then
			vim.g.autorun_cmd = cmd
			print("updated new autorun command")
		else
			print("the input is blank, the autorun cmd is not changed.")
		end
	end)
end

function M.update_autorun_cmd_silent()
	if vim.g.autorun_cmd_silent then
		print("Commands will not be ran silently!")
	else
		print("Commands will be ran silently!")
	end
	vim.g.autorun_cmd_silent = not vim.g.autorun_cmd_silent
end

function M.run()
	local run_cmd = vim.g.autorun_cmd
	if run_cmd == nil then
		print("No command yet")
		return
	end

	local cmd = { run_cmd } -- create for later modification
	if vim.g.autorun_cmd_silent then
		table.insert(cmd, "--silent")
		print("Ran command silently")
	end

	if vim.g.autorun_cmd_notify then
		table.insert(cmd, "--notify")
	end

	if git.in_git_repo() then
		git.run_shell_in_root("tmux_popupcmd", cmd)
	else
		run_shell.just_run("tmux_popupcmd", cmd)
	end
end

return M
