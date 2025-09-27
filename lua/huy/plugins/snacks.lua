return function()
	local snacks = require("snacks")
	vim.g.snacks_animate = false
	snacks.setup({
		bigfile = { enabled = true },
		-- dashboard = { enabled = true },
		-- explorer = { enabled = true },
		-- indent = { enabled = true },
		input = { enabled = true },
		-- picker = { enabled = true },
		-- notifier = { enabled = true },
		quickfile = { enabled = true },
		scope = { enabled = true },
		-- scroll = { enabled = true },
		-- statuscolumn = { enabled = true },
		words = { enabled = true },
		picker = { enabled = true },
	})
end
