return function()
	local bufferline = require("bufferline")
	bufferline.setup({
		require("bufferline").setup({
			highlights = require("catppuccin.special.bufferline").get_theme(),
		}),
	})
end
