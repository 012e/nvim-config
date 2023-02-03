local cmd = vim.api.nvim_create_user_command

cmd("Find", "lua require('telescope').extensions.smart_open.smart_open({cwd_only = true})", { nargs = "?" })

-- Source project configs
local huyproject = require("huy-utils.huyproject")
cmd("Source", huyproject.source, { nargs = "?" })

local runner = require("huy-utils/runner")
cmd("Cmd", runner.update_autorun_cmd, { nargs = "?" })
cmd("Scmd", runner.update_autorun_cmd_silent, { nargs = "?" })
