-- Setup Harpoon
local harpoon = require('harpoon')

harpoon:setup()

-- Add file to Harpoon
vim.keymap.set('n', '<leader>hm', function()
    harpoon:list():add()
end, { desc = 'Harpoon: Add file' })

-- Open Harpoon menu
vim.keymap.set('n', '<leader>hl', function()
    harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = 'Harpoon: List files' })

-- Navigate to stored files
vim.keymap.set('n', '<leader>su', function()
    harpoon:list():select(1)
end, { desc = 'Harpoon: File 1' })

vim.keymap.set('n', '<leader>si', function()
    harpoon:list():select(2)
end, { desc = 'Harpoon: File 2' })

vim.keymap.set('n', '<leader>so', function()
    harpoon:list():select(3)
end, { desc = 'Harpoon: File 3' })

vim.keymap.set('n', '<leader>sp', function()
    harpoon:list():select(4)
end, { desc = 'Harpoon: File 4' })

-- Navigate previous and next Harpoon files
vim.keymap.set('n', '<C-S-p>', function()
    harpoon:list():prev()
end, { desc = 'Harpoon: Previous file' })

vim.keymap.set('n', '<C-S-n>', function()
    harpoon:list():next()
end, { desc = 'Harpoon: Next file' })
