local job = require("plenary.job")

M = {}

local function run(cmd, arguments, cwd)
	job:new({
		command = cmd,
		args = arguments,
		cwd = cwd,
	}):start()
end

M.run = run

local function get_exit_code(cmd, arguments, cwd)
	job:new({
		command = cmd,
		args = arguments,
		cwd = cwd,
		on_exit = function(_, exit_code)
			return exit_code
		end,
	})
end

M.get_exit_code = get_exit_code

local function just_get_exit_code(cmd, arguments)
	return get_exit_code(cmd, arguments, vim.fn.getcwd())
end

M.just_get_exit_code = just_get_exit_code

local function get_stdout(cmd, arguments, cwd)
	job:new({
		command = cmd,
		args = arguments,
		cwd = cwd,
		on_exit = function(j, _)
			return j:result()
		end,
	})
end

M.get_stdout = get_stdout

local function just_get_stdout(cmd, arguments)
	return get_stdout(cmd, arguments, vim.fn.getcwd())
end

M.just_get_stdout = just_get_stdout

local function just_run(cmd, arguments)
	run(cmd, arguments, vim.fn.getcwd())
end

M.just_run = just_run

return M
