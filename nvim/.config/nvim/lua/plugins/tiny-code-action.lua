require('tiny-code-action').setup({
    backend = 'vim',
    picker = 'telescope',
})

vim.keymap.set({ 'n', 'x' }, '<leader>ca', function()
    require('tiny-code-action').code_action()
end, {
    noremap = true,
    silent = true,
    desc = 'LSP Code Actions',
})
