local u = require("huy.keybindings.utils")

-- Cycle only the current split's buffers (see lua/huy/winbuf.lua)
u.n("<C-S-L>", function() require("huy.winbuf").cycle(1) end)
u.n("<C-S-H>", function() require("huy.winbuf").cycle(-1) end)
u.any("<F11>", u.cmd('lua require("harpoon.mark").toggle_file()'))
u.any("<C-H>", u.cmd('lua require("harpoon.ui").nav_prev()'))
u.any("<C-L>", u.cmd('lua require("harpoon.ui").nav_next()'))
u.any("<F29>", u.cmd('lua require("harpoon.ui").toggle_quick_menu()')) -- ctrl + f9
u.nl("<leader>", u.cmd('lua require("harpoon.ui").toggle_quick_menu()'))

u.nl("k", u.cmd("SmartCursorMoveUp"))
u.nl("j", u.cmd("SmartCursorMoveDown"))
u.nl("l", u.cmd("SmartCursorMoveRight"))
u.nl("h", u.cmd("SmartCursorMoveLeft"))
