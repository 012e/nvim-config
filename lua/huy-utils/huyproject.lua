local fs = require("huy-utils/fs")
local git = require("huy-utils/git")
local utils = require("huy-utils")

M = {}

local function source_if_exist(name)
	if fs.exists(name) then
		vim.cmd("source " .. name)
		print("source " .. name)
	end
end

local function luafile_if_exist(name)
	if fs.exists(name) then
		vim.cmd("luafile " .. name)
		print("luafile " .. name)
	end
end

-- Source project config files
function M.source()
	local git_root = git.get_git_root()
	source_if_exist(git_root .. "/huyproject/nvim.vim")
	luafile_if_exist(git_root .. "/huyproject/nvim.lua")

	source_if_exist(git_root .. "/.huyproject/nvim.vim")
	luafile_if_exist(git_root .. "/.huyproject/nvim.lua")
end

return M
