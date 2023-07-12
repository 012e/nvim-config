local cmd = vim.api.nvim_create_user_command

cmd("Find", "Telescope smart_open", { nargs = "?" })

-- Source project configs
local huyproject = require("huy-utils.huyproject")
cmd("Source", huyproject.source, { nargs = "?" })

local runner = require("huy-utils/runner")
cmd("Cmd", runner.update_autorun_cmd, { nargs = "?" })
cmd("Scmd", runner.update_autorun_cmd_silent, { nargs = "?" })

-- find commands {{{
cmd("FindCommand", function()
	-- require("telescope.builtin").commands(require("telescope.themes").get_dropdown({ previewer = false }))
	require("telescope.builtin").commands()
end, { nargs = "?" })
-- }}}
