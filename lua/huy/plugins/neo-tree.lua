return function()
	require("neo-tree").setup({
		close_if_last_window = true,
		window = {
			position = "right",
			width = 30,
			mappings = {
				["p"] = { "toggle_preview", config = { use_float = true } },
				["w"] = "open",
				["<C-;>"] = "noop",
			},
		},
		source_selector = {
			winbar = true,
		},
		filesystem = {
			group_empty_dirs = true, -- collapse chains of single-child dirs (a/b/c) into one node
			scan_mode = "deep", -- scan ahead so empty-dir grouping works on first expand
			components = {
				harpoon_index = function(config, node, state) -- show harpoon
					local Marked = require("harpoon.mark")
					local path = node:get_id()
					local succuss, index = pcall(Marked.get_index_of, path)
					if succuss and index and index > 0 then
						return {
							text = string.format(" ⥤ %d", index), -- <-- Add your favorite harpoon like arrow here
							highlight = config.highlight or "NeoTreeDirectoryIcon",
						}
					else
						return {}
					end
				end,
			},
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
			renderers = {
				file = {
					{ "icon" },
					{ "name", use_git_status_colors = true },
					{ "harpoon_index" }, --> This is what actually adds the component in where you want it
					{ "diagnostics" },
					{ "git_status", highlight = "NeoTreeDimText" },
				},
			},
		},
	})
end
