local function git_root_or_current_dir()
  local git = require("huy-utils.git")
  if git.in_git_repo() then
    return { git.get_git_root(), "images" }
  else
    return { "%:p:h", "images" }
  end
end
local function file_exists(name)
  local f = io.open(name, "r")
  if f ~= nil then
    io.close(f)
    return true
  else
    return false
  end
end

return function()
  require("clipboard-image").setup {
    default = {
      img_dir = git_root_or_current_dir,
      img_dir_txt = "/images",
      img_name = function()
        return vim.fn.input({ prompt = 'Name (without extension): ' })
      end,
    },
    asciidoc = {
      img_dir_txt = "",
    },
    typst = {
      img_dir_txt = "/images",
      affix = '#image("%s")'
    },
  }
end
