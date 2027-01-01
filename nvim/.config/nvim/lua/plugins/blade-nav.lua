vim.api.nvim_create_autocmd('FileType', {
    pattern = { 'blade', 'php' },
    once = true,
    callback = function()
        require('blade-nav').setup({
            close_tag_on_complete = true,
        })
    end,
})
