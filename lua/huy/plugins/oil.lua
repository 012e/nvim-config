return function()
  require("oil").setup({
    float = {
      padding = 10,
      max_width = 50,
    },
    delete_to_trash = true,
    skip_confirm_for_simple_edits = true,
  })
end
