local loaded = false

local function load_conform()
    if loaded then
        return
    end

    vim.cmd.packadd("conform.nvim")

    require("conform").setup({
        formatters_by_ft = {
            blade = { "blade-formatter" },
            php = { "php_cs_fixer" },
            twig = { "djlint" },
        },

        format_on_save = {
            timeout_ms = 3000,
            lsp_format = "never",
        },
    })

    loaded = true
end

-- Load Conform when opening supported files
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "php", "blade", "twig" },
    callback = load_conform,
})

-- Manual formatting
vim.api.nvim_create_user_command("ConformFormat", function()
    load_conform()

    require("conform").format({
        async = false,
        lsp_format = "never",
    })
end, {})

-- Formatter information
vim.api.nvim_create_user_command("ConformInfo", function()
    load_conform()
    vim.cmd("ConformInfo")
end, {})
