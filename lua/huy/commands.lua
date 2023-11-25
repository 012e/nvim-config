local cmd = vim.api.nvim_create_user_command
local shortcuts = require("shortcuts.format")

local runner = require("huy-utils/runner")
cmd("Cmd", runner.update_autorun_cmd, { nargs = "?" })
cmd("Scmd", runner.update_autorun_cmd_silent, { nargs = "?" })
cmd("Cp", "w !xclip -selection clipoard; echo 'copied whole file to clipboard'", { nargs = "?" })

-- find commands {{{
cmd("FindCommand", function()
  -- require("telescope.builtin").commands(require("telescope.themes").get_dropdown({ previewer = false }))
  require("telescope.builtin").commands()
end, { nargs = "?" })
-- }}}

-- automaticallly format buffer
cmd("FormatAutoWrite", shortcuts.auto_format_write, { nargs = "?" })
cmd("FormatAuto", shortcuts.auto_format_write, { nargs = "?" })
