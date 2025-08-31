return function()
	local bufferline = require("bufferline")
	bufferline.setup({
		highlights = require("catppuccin.groups.integrations.bufferline").get_theme({
			styles = { "italic", "bold" },
			custom = {
				all = {
					fill = { bg = "#000000" },
				},
				latte = {
					background = { fg = "#000000" },
				},
			},
		}),
	})
end
