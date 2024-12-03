return function()
	require("refactoring").setup()
	require("telescope").load_extension("refactoring")

	vim.keymap.set({ "n", "x" }, "<C-r>h", function()
		require("telescope").extensions.refactoring.refactors()
	end)

	vim.keymap.set("x", "<C-r><C-m>", function()
		require("refactoring").refactor("Extract Function")
	end)

	vim.keymap.set("x", "<C-r>v", function()
		require("refactoring").refactor("Extract Variable")
	end)
	-- Inline func supports only normal
	vim.keymap.set({ "n", "x" }, "<C-r>i", function()
		require("refactoring").refactor("Inline Variable")
	end)
	-- Inline var supports both normal and visual mode
	vim.keymap.set("n", "<C-r>rb", function()
		require("refactoring").refactor("Extract Block")
	end)
	vim.keymap.set("n", "<C-r>rbf", function()
		require("refactoring").refactor("Extract Block To File")
	end)
	-- Extract block supports only normal mode
end
