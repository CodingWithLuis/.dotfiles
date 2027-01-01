local trouble = require("trouble")

trouble.setup({})

local map = vim.keymap.set

-- Trouble diagnostics
map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", {
    desc = "Toggle Trouble",
})

-- Buffer diagnostics
map("n", "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", {
    desc = "Buffer Diagnostics (Trouble)",
})

-- Symbols
map("n", "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", {
    desc = "Symbols (Trouble)",
})

-- LSP definitions / references
map("n", "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", {
    desc = "LSP Definitions / references",
})

-- Location list
map("n", "<leader>xL", "<cmd>Trouble loclist toggle<cr>", {
    desc = "Location List (Trouble)",
})

-- Quickfix
map("n", "<leader>xq", "<cmd>Trouble qflist toggle<cr>", {
    desc = "Trouble Quickfix",
})
