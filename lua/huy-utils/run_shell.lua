local job = require("plenary.job")

local M = {}

function M.run(cmd, arguments, cwd)
  job:new({
    command = cmd,
    args = arguments,
    cwd = cwd,
  }):start()
end

-- simply run command in the background
function M.just_run(cmd, arguments)
  M.run(cmd, arguments, vim.fn.getcwd())
end

function M.get_stdout_sync(cmd, do_strip)
  local f = assert(io.popen(cmd))
  local s = assert(f:read("*a"))
  f:close()
  if do_strip then
    s = string.gsub(s, "^%s+", "")
    s = string.gsub(s, "%s+$", "")
    s = string.gsub(s, "[\n\r]+", " ")
  end
  return s
end

function M.get_exit_code_sync(cmd)
  return os.execute(cmd .. " > /dev/null 2>&1") -- discard any stdout and stderr
end

return M
