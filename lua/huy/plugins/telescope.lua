return function()
  require("telescope").setup({
    defaults = {
      defaults = {
        path_display = { "smart" },
      },
      mappings = {
        i = {
          ["<ESC>"] = require("telescope.actions").close,
          ["<C-j>"] = require("telescope.actions").move_selection_next,
          ["<C-k>"] = require("telescope.actions").move_selection_previous,
        },
      },
    },
    extensions = {
      fzf = {
        fuzzy = true,               -- false will only do exact matching
        override_generic_sorter = true, -- override the generic sorter
        override_file_sorter = true, -- override the file sorter
        case_mode = "smart_case",   -- or "ignore_case" or "respect_case"
      },
      smart_open = {
        show_scores = false,
        ignore_patterns = { "*.git/*", "*/tmp/*" },
        match_algorithm = "fzy",
        disable_devicons = false,
      },
      -- fzy_native = {
      -- 	override_generic_sorter = false,
      -- 	override_file_sorter = true,
      -- },
    },
    pickers = {
      find_files = {
        theme = "dropdown",
      },
    },
  })
  -- require("telescope").load_extension("fzf")
  -- require("telescope").load_extension("fzy_native")
end
