local gitsigns = require("gitsigns")

gitsigns.setup({
    signcolumn = false,
    numhl = true,
    trouble = false,
    max_file_length = 10000,

    on_attach = function(bufnr)
        local map = vim.keymap.set

        map("n", "<leader>hs", gitsigns.stage_hunk, {
            buffer = bufnr,
            desc = "Stage hunk",
        })

        map("n", "<leader>hu", gitsigns.undo_stage_hunk, {
            buffer = bufnr,
            desc = "Undo stage hunk",
        })

        map("n", "<leader>hr", gitsigns.reset_hunk, {
            buffer = bufnr,
            desc = "Reset hunk",
        })

        map("n", "<leader>hp", gitsigns.preview_hunk, {
            buffer = bufnr,
            desc = "Preview hunk",
        })

        map("n", "<leader>hj", gitsigns.next_hunk, {
            buffer = bufnr,
            desc = "Next hunk",
        })

        map("n", "<leader>hk", gitsigns.prev_hunk, {
            buffer = bufnr,
            desc = "Previous hunk",
        })
    end,
})
