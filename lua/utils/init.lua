M = {}
M.get_stdout_from_cmd = function(cmd)
	local f = assert(io.popen(cmd))
	local s = assert(f:read("*a"))
	f:close()
	s = string.gsub(s, "^%s+", "")
	s = string.gsub(s, "%s+$", "")
	s = string.gsub(s, "[\n\r]+", " ")
	return s
end

return M
