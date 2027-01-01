require("undotree").setup({})

vim.keymap.set("n", "<leader>u", function()
    require("undotree").toggle()
end, { desc = "Undo Tree: Toggle" })

vim.keymap.set("n", "<leader>uo", function()
    require("undotree").open()
end, { desc = "Undo Tree: Open" })

vim.keymap.set("n", "<leader>uc", function()
    require("undotree").close()
end, { desc = "Undo Tree: Close" })
