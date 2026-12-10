-- Per-split buffer tabs, drawn in each window's winbar.
-- Each normal window remembers the buffers opened in it; ]b / [b cycle through them.

local M = {}
local EXPR = "%{%v:lua.require'huy.winbuf'.render()%}"

local function is_normal(win, buf)
	return vim.api.nvim_win_get_config(win).relative == ""
		and vim.bo[buf].buftype == ""
		and vim.bo[buf].filetype ~= "neo-tree"
end

local function list_for(win)
	return vim.tbl_filter(function(b)
		return vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted
	end, vim.w[win].winbuf_list or {})
end

local function track()
	local win = vim.api.nvim_get_current_win()
	local buf = vim.api.nvim_win_get_buf(win)
	if not is_normal(win, buf) then
		if vim.wo[win].winbar == EXPR then
			vim.wo[win].winbar = ""
		end
		return
	end
	local list = list_for(win)
	if not vim.tbl_contains(list, buf) then
		table.insert(list, buf)
	end
	vim.w[win].winbuf_list = list
	if vim.wo[win].winbar ~= EXPR then
		vim.wo[win].winbar = EXPR
	end
end

-- Icon highlight = devicon foreground on the tab's background (TabLine / TabLineSel)
local icon_hl_cache = {}

local function icon_hl(devicon_hl, base)
	local key = devicon_hl .. "_" .. base
	if icon_hl_cache[key] then
		return icon_hl_cache[key]
	end
	local name = "WinBuf" .. base .. devicon_hl
	local fg = vim.api.nvim_get_hl(0, { name = devicon_hl, link = false }).fg
	local base_hl = vim.api.nvim_get_hl(0, { name = base, link = false })
	vim.api.nvim_set_hl(0, name, { fg = fg or base_hl.fg, bg = base_hl.bg })
	icon_hl_cache[key] = name
	return name
end

vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("huy_winbuf_hl", { clear = true }),
	callback = function()
		icon_hl_cache = {}
	end,
})

local function icon_for(buf, base)
	local ok, devicons = pcall(require, "nvim-web-devicons")
	if not ok then
		return ""
	end
	local path = vim.api.nvim_buf_get_name(buf)
	local icon, hl = devicons.get_icon(vim.fn.fnamemodify(path, ":t"), vim.fn.fnamemodify(path, ":e"))
	if not icon then
		icon, hl = devicons.get_icon_by_filetype(vim.bo[buf].filetype, { default = true })
	end
	if not icon then
		return ""
	end
	return "%#" .. icon_hl(hl, base) .. "#" .. icon .. " %#" .. base .. "#"
end

function M.render()
	local win = vim.g.statusline_winid
	if not win or not vim.api.nvim_win_is_valid(win) then
		win = vim.api.nvim_get_current_win()
	end
	local cur = vim.api.nvim_win_get_buf(win)
	local parts = {}
	for _, b in ipairs(list_for(win)) do
		local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(b), ":t")
		name = (name == "" and "[No Name]" or name):gsub("%%", "%%%%")
		local mod = vim.bo[b].modified and " ●" or ""
		local base = b == cur and "TabLineSel" or "TabLine"
		table.insert(parts, "%#" .. base .. "# " .. icon_for(b, base) .. name .. mod .. " ")
	end
	return table.concat(parts) .. "%#TabLineFill#"
end

function M.cycle(step)
	local list = list_for(0)
	if #list < 2 then
		return
	end
	local cur = vim.api.nvim_get_current_buf()
	for i, b in ipairs(list) do
		if b == cur then
			vim.api.nvim_set_current_buf(list[(i - 1 + step) % #list + 1])
			return
		end
	end
end

vim.api.nvim_create_autocmd({ "BufWinEnter", "WinEnter", "FileType" }, {
	group = vim.api.nvim_create_augroup("huy_winbuf", { clear = true }),
	callback = track,
})

-- Remove the current buffer from this split's tabs only.
-- The buffer is deleted only when no other split still has it as a tab.
function M.close()
	local win = vim.api.nvim_get_current_win()
	local buf = vim.api.nvim_get_current_buf()
	if vim.bo[buf].modified then
		vim.notify("Buffer has unsaved changes", vim.log.levels.WARN)
		return
	end
	local list = list_for(win)
	local idx
	for i, b in ipairs(list) do
		if b == buf then
			idx = i
		end
	end
	if idx then
		table.remove(list, idx)
	end
	vim.w[win].winbuf_list = list

	local next_buf = list[math.min(idx or 1, #list)]
	if next_buf then
		vim.api.nvim_win_set_buf(win, next_buf)
	else
		vim.cmd("enew")
	end

	for _, w in ipairs(vim.api.nvim_list_wins()) do
		if vim.api.nvim_win_get_buf(w) == buf or vim.tbl_contains(vim.w[w].winbuf_list or {}, buf) then
			return
		end
	end
	if vim.api.nvim_buf_is_valid(buf) then
		vim.api.nvim_buf_delete(buf, {})
	end
end

-- Used by the resession extension (lua/resession/extensions/winbuf.lua)
M.is_normal = is_normal
M.list = list_for

vim.keymap.set("n", "]b", function() M.cycle(1) end, { desc = "Next buffer in this split" })
vim.keymap.set("n", "[b", function() M.cycle(-1) end, { desc = "Previous buffer in this split" })
vim.keymap.set("n", "<leader>bd", M.close, { desc = "Close buffer in this split" })

return M
