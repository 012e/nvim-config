local run_shell = require("huy-utils/run_shell")

local M = {}

function M.send(title, msg)
  run_shell.just_run("notify-send", { title, msg })
end

return M
