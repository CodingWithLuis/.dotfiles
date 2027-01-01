require("lspsaga").setup({
    symbol_in_winbar = {
        enable = true,
    },
})

local map = vim.keymap.set

map("n", "<leader>ca", "<cmd>Lspsaga code_action<CR>", {
    desc = "LSP: Code Action",
})

map("n", "<leader>gr", "<cmd>Lspsaga rename<CR>", {
    desc = "LSP: Rename",
})

map("n", "<leader>lz", "<cmd>Lspsaga term_toggle lazygit<CR>", {
    desc = "Lspsaga: Toggle Lazygit",
})

map("n", "<leader>o", "<cmd>Lspsaga outline<CR>", {
    desc = "Lspsaga: Outline",
})
