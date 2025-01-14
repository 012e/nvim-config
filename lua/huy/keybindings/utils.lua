local M = {}

function M.n(key, action, opt)
	if opt == nil then
		vim.keymap.set("n", key, action, def_opts)
	else
		vim.keymap.set("n", key, action, opt)
	end
end

function M.i(key, action, opt)
	if opt == nil then
		vim.keymap.set("i", key, action, def_opts)
	else
		vim.keymap.set("i", key, action, opt)
	end
end

function M.v(key, action, opt)
	if opt == nil then
		vim.keymap.set("v", key, action, def_opts)
	else
		vim.keymap.set("v", key, action, opt)
	end
end

function M.nv(key, action, opt)
	M.n(key, action, opt)
	M.v(key, action, opt)
end

function M.any(key, action, opt)
	M.n(key, action, opt)
	M.i(key, action, opt)
	M.v(key, action, opt)
end

function M.nl(key, action, opt)
	M.n("<leader>" .. key, action, opt)
end

function M.il(key, action, opt)
	M.i("<leader>" .. key, action, opt)
end

function M.vl(key, action, opt)
	M.v("<leader>" .. key, action, opt)
end

function M.anyl(key, action, opt)
	M.any("<leader>" .. key, action, opt)
end

function M.cmd(command)
	return "<cmd>" .. command .. "<cr>"
end
--
function M.lua(command)
	return M.cmd("lua " .. command)
end

function M.insert_cmd(command)
	return "<C-o>" .. command
end

return M
