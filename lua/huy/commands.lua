local cmd = vim.api.nvim_create_user_command

local runner = require("huy-utils/runner")
cmd("Cmd", runner.update_autorun_cmd, { nargs = "?" })
cmd("Scmd", runner.update_autorun_cmd_silent, { nargs = "?" })
cmd("Cp", "w !xclip -selection clipoard; echo 'copied whole file to clipboard'", { nargs = "?" })
cmd("Format", function(args)
  local range = nil
  if args.count ~= -1 then
    local end_line = vim.api.nvim_buf_get_lines(0, args.line2 - 1, args.line2, true)[1]
    range = {
      start = { args.line1, 0 },
      ["end"] = { args.line2, end_line:len() },
    }
  end
  require("conform").format({ async = true, lsp_format = "fallback", range = range })
end, { range = true })

-- find commands {{{
cmd("FindCommand", function()
  -- require("telescope.builtin").commands(require("telescope.themes").get_dropdown({ previewer = false }))
  require("telescope.builtin").commands()
end, { nargs = "?" })
-- }}}
