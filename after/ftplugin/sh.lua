local script_name = require("huy-utils").get_file_name()
-- Add execute permisson for the script
require("huy-utils.run_shell").just_run("chmod", { "+x", script_name })
vim.g.autorun_cmd = script_name
