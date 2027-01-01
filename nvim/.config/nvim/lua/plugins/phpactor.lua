vim.api.nvim_create_autocmd("FileType", {
    pattern = "php",
    once = true,
    callback = function()
        vim.cmd.packadd("plenary.nvim")
        vim.cmd.packadd("nvim-lspconfig")
        vim.cmd.packadd("phpactor.nvim")

        require("phpactor").setup({})

        vim.lsp.config("phpactor", {
            cmd = {
                vim.fn.stdpath("data") .. "/mason/packages/phpactor/phpactor",
                "language-server",
            },
        })

        vim.lsp.enable("phpactor")
    end,
})

vim.lsp.config("phpactor", {
    cmd = {
        vim.fn.stdpath("data") .. "/mason/packages/phpactor/phpactor",
        "language-server",
    },
    filetypes = { "php" },
    root_markers = {
        "composer.json",
        ".phpactor.json",
        ".phpactor.yml",
        ".git",
    },
    workspace_required = true,
})

vim.lsp.enable("phpactor")
