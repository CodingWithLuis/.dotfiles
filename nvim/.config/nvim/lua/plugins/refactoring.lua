local refactoring = require("refactoring")

refactoring.setup({})

vim.keymap.set("x", "<leader>re", function()
    refactoring.refactor("Extract Function")
end, { desc = "Extract Function" })

vim.keymap.set("x", "<leader>rf", function()
    refactoring.refactor("Extract Function To File")
end, { desc = "Extract Function to File" })

vim.keymap.set("x", "<leader>rv", function()
    refactoring.refactor("Extract Variable")
end, { desc = "Extract Variable" })

vim.keymap.set("n", "<leader>rI", function()
    refactoring.refactor("Inline Function")
end, { desc = "Inline Function" })

vim.keymap.set({ "n", "x" }, "<leader>ri", function()
    refactoring.refactor("Inline Variable")
end, { desc = "Inline Variable" })

vim.keymap.set("n", "<leader>rb", function()
    refactoring.refactor("Extract Block")
end, { desc = "Extract Block" })

vim.keymap.set("n", "<leader>rbf", function()
    refactoring.refactor("Extract Block To File")
end, { desc = "Extract Block to File" })
