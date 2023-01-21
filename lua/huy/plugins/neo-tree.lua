return function()
	require("neo-tree").setup({
		close_if_last_window = true,
		window = {
			position = "right",
			width = 30,
		},
		source_selector = {
			winbar = true,
		},
		filesystem = {
			commands = {
				-- override delete (d shortcut) to use trash-rm instead of /bin/rm
				delete = function(state)
					local inputs = require("neo-tree.ui.inputs")
					local path = state.tree:get_node().path
					local msg = "Are you sure you want to delete " .. path
					inputs.confirm(msg, function(confirmed)
						if not confirmed then
							return
						end

						vim.fn.system({ "trash-put", vim.fn.fnameescape(path) })
						require("neo-tree.sources.manager").refresh(state.name)
					end)
				end,
			},
		},
	})
end
