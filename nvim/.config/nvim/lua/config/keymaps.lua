-- Leader keys
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- General options
vim.o.number = true
vim.o.relativenumber = true
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.cursorline = true
vim.o.signcolumn = 'yes'
vim.o.scrolloff = 8
vim.o.joinspaces = false

vim.opt.list = true
vim.opt.smartindent = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.undofile = true
vim.opt.hlsearch = false
vim.opt.incsearch = true

-- vim.o.autocomplete = true
vim.opt.complete:append('o')
vim.o.completeopt = 'menuone,noselect,popup,fuzzy'
vim.o.pumheight = 10
vim.o.pumborder = 'rounded'

-- Navigate completion menu
-- vim.keymap.set('i', '<Tab>', function()
--     if vim.fn.pumvisible() == 1 then
--         return '<C-n>'
--     end
--
--     return '<Tab>'
-- end, { expr = true, noremap = true, silent = true })

-- Reduce completion delays
vim.o.updatetime = 300
vim.o.timeoutlen = 400

vim.schedule(function()
    vim.o.clipboard = 'unnamedplus'
end)

-- Keymap helper
local map = vim.keymap.set

-- Select all
map('n', '<C-a>', 'gg<S-v>G', { desc = 'Select all' })

-- Save and quit
map('n', '<C-w>', '<CMD>write<CR>', { desc = 'Save file' })
map('n', '<C-q>', '<CMD>quit<CR>', { desc = 'Quit Neovim' })

-- Window navigation
map('n', '<Left>', '<C-w>h', { desc = 'Move to left window' })
map('n', '<Down>', '<C-w>j', { desc = 'Move to lower window' })
map('n', '<Up>', '<C-w>k', { desc = 'Move to upper window' })
map('n', '<Right>', '<C-w>l', { desc = 'Move to right window' })

-- Buffers
map('n', '<C-x>', '<CMD>bdelete<CR>', { desc = 'Delete current buffer' })
map('n', '<leader>nb', '<CMD>bnext<CR>', { desc = 'Next buffer' })
map('n', '<leader>pb', '<CMD>bprevious<CR>', { desc = 'Previous buffer' })

-- Splitting windows
map('n', '<leader>vs', '<CMD>vsplit<CR>', { desc = 'Vertical split' })
map('n', '<leader>sh', '<CMD>split<CR>', { desc = 'Horizontal split' })

-- Resize windows
map('n', '<C-Right>', '<CMD>vertical resize +5<CR>', { desc = 'Increase width' })
map('n', '<C-Left>', '<CMD>vertical resize -5<CR>', { desc = 'Decrease width' })
map('n', '<C-Up>', '<CMD>resize +5<CR>', { desc = 'Increase height' })
map('n', '<C-Down>', '<CMD>resize -5<CR>', { desc = 'Decrease height' })

-- Move selected lines
map('v', 'J', ":m '>+1<CR>gv=gv")
map('v', 'K', ":m '<-2<CR>gv=gv")

-- Clipboard
map({ 'n', 'v' }, '<leader>y', '"+y', { desc = 'Yank to system clipboard' })
map('n', '<leader>Y', '"+Y', { desc = 'Yank line to system clipboard' })

-- Better joining
map('n', 'J', 'mzJ`z')

-- Keep search results centered
map('n', 'n', 'nzzzv')
map('n', 'N', 'Nzzzv')

-- Paste without overwriting register
map('x', '<leader>p', '"_dP')

-- Tmux sessionizer
map('n', 'ns', '<CMD>silent !tmux neww tmux-sessionizer<CR>')

-- Make current file executable
map('n', '<leader>e', '<CMD>!chmod +x %<CR>', { silent = true })

-- Keep cursor centered when scrolling
map('n', '<C-d>', '<C-d>zz')
map('n', '<C-u>', '<C-u>zz')

-- Open .env
map('n', '<leader>ee', '<CMD>vsplit .env<CR>')

-- Oil
map('n', '-', '<CMD>Oil --float<CR>', { desc = 'Open parent directory' })

-- Telescope Autocompletion compatibility
vim.api.nvim_create_autocmd('FileType', {
    group = vim.api.nvim_create_augroup('my.completion', { clear = true }),
    pattern = 'TelescopePrompt',
    callback = function(ev)
        vim.opt_local.autocomplete = false
    end,
})
