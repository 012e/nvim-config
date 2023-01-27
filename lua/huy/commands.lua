local cmd = vim.api.nvim_create_user_command

-- Source project configs
cmd("Source", require("huy-utils/huyproject").source, { nargs = "?" })
