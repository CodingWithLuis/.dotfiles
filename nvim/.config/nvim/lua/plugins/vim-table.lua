vim.api.nvim_create_autocmd("FileType", {
    pattern = "markdown",
    callback = function()
        vim.keymap.set("n", "<leader>tm", "<cmd>TableModeToggle<CR>", {
            buffer = true,
            desc = "Markdown: Toggle Table Mode",
        })
    end,
})
