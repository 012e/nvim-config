-- Floating tmux terminal toggled with <C-\>, mirroring `tpop toggle`:
-- an 80%x80% float attached to a per-nvim tmux session that keeps running
-- while hidden. The session is killed when nvim exits.
local M = {}

local session = "nvim-popup-" .. vim.fn.getpid()
local buf, win

local function open_win()
	local w = math.floor(vim.o.columns * 0.8)
	local h = math.floor(vim.o.lines * 0.8)
	win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		width = w,
		height = h,
		col = math.floor((vim.o.columns - w) / 2),
		row = math.floor((vim.o.lines - h) / 2),
		style = "minimal",
		border = "rounded",
	})
end

local function hide()
	if win and vim.api.nvim_win_is_valid(win) then
		vim.api.nvim_win_hide(win)
	end
	win = nil
end

function M.toggle()
	if win and vim.api.nvim_win_is_valid(win) then
		return hide()
	end

	if buf and vim.api.nvim_buf_is_valid(buf) then
		open_win()
	else
		buf = vim.api.nvim_create_buf(false, true)
		vim.bo[buf].bufhidden = "hide"
		open_win()
		-- env -u TMUX: allow nesting when nvim itself runs inside tmux
		vim.fn.jobstart({ "env", "-u", "TMUX", "tmux", "new-session", "-A", "-s", session, "-c", vim.fn.getcwd() }, {
			term = true,
			on_exit = function()
				vim.schedule(function()
					hide()
					if buf and vim.api.nvim_buf_is_valid(buf) then
						vim.api.nvim_buf_delete(buf, { force = true })
					end
					buf = nil
				end)
			end,
		})
		vim.keymap.set("t", "<C-\\>", M.toggle, { buffer = buf, nowait = true, desc = "Hide popup terminal" })
	end
	vim.cmd.startinsert()
end

vim.api.nvim_create_autocmd("VimResized", {
	callback = function()
		if win and vim.api.nvim_win_is_valid(win) then
			hide()
			open_win()
		end
	end,
})

vim.keymap.set("n", "<C-\\>", M.toggle, { desc = "Toggle popup terminal" })

vim.api.nvim_create_autocmd("VimLeavePre", {
	callback = function()
		vim.fn.system({ "tmux", "kill-session", "-t", "=" .. session })
	end,
})

return M
