return function()
	local resession = require("resession")
	resession.setup({
		extensions = { winbuf = {} }, -- per-split tabs, see lua/resession/extensions/winbuf.lua
	})

	-- One session per git repo, auto-loaded when nvim starts with no args
	-- (same behaviour as the old neovim-session-manager GitSession mode)
	local function session_name()
		return vim.fs.root(vim.fn.getcwd(), ".git")
	end
	local opts = { dir = "dirsession" }

	vim.api.nvim_create_autocmd("StdinReadPre", {
		callback = function()
			vim.g.using_stdin = true
		end,
	})
	vim.api.nvim_create_autocmd("VimEnter", {
		nested = true,
		callback = function()
			local name = session_name()
			if name and vim.fn.argc(-1) == 0 and not vim.g.using_stdin then
				resession.load(name, vim.tbl_extend("force", opts, { silence_errors = true }))
			end
		end,
	})
	vim.api.nvim_create_autocmd("VimLeavePre", {
		callback = function()
			local name = session_name()
			if name then
				resession.save(name, vim.tbl_extend("force", opts, { notify = false }))
			end
		end,
	})

	vim.keymap.set("n", "<leader>ss", resession.save, { desc = "Save session" })
	vim.keymap.set("n", "<leader>sl", resession.load, { desc = "Load session" })
	vim.keymap.set("n", "<leader>sd", resession.delete, { desc = "Delete session" })
end
