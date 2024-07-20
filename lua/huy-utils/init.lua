local nui_input = require("nui.input")
local event = require("nui.utils.autocmd").event

local M = {}

function M.get_file_name()
  return vim.api.nvim_buf_get_name(0)
end

function M.just_input(config, func)
  local prompt = config.prompt
  local default = config.default
  local input = nui_input({
    position = "50%",
    size = {
      width = prompt:len() + 6,
    },
    border = {
      style = "single",
      text = {
        top = config.prompt,
        top_align = "center",
      },
    },
    win_options = {
      winhighlight = "Normal:Normal,FloatBorder:Normal",
    },
  }, {
    prompt = "> ",
    default_value = default,
    on_submit = func,
  })

  -- mount/open the component
  input:mount()

  -- unmount component when cursor leaves buffer
  input:on(event.BufLeave, function()
    input:unmount()
  end)

  -- close popup on esc
  input:map("i", "<Esc>", function()
    input:unmount()
  end, { noremap = true })
  input:map("n", "<Esc>", function()
    input:unmount()
  end, { noremap = true })
end

return M
