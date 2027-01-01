require("laravel").setup({
    lsp_server = "phpactor",
})

-- Keymaps
local map = vim.keymap.set

map("n", "<leader>ll", function()
    Laravel.pickers.laravel()
end, { desc = "Laravel: Open Laravel Picker" })

map("n", "<leader>lf", function()
    Laravel.commands.run("view:finder")
end, { desc = "Laravel: Open View Finder" })

map("n", "<leader>la", function()
    Laravel.pickers.artisan()
end, { desc = "Laravel: Open Artisan Picker" })

map("n", "<leader>lt", function()
    Laravel.commands.run("actions")
end, { desc = "Laravel: Open Actions Picker" })

map("n", "<leader>lr", function()
    Laravel.pickers.routes()
end, { desc = "Laravel: Open Routes Picker" })

map("n", "<leader>lh", function()
    Laravel.run("artisan docs")
end, { desc = "Laravel: Open Documentation" })

map("n", "<leader>lm", function()
    Laravel.pickers.make()
end, { desc = "Laravel: Open Make Picker" })

map("n", "<leader>lc", function()
    Laravel.pickers.commands()
end, { desc = "Laravel: Open Commands Picker" })

map("n", "<leader>lo", function()
    Laravel.pickers.resources()
end, { desc = "Laravel: Open Resources Picker" })

map("n", "<leader>lp", function()
    Laravel.commands.run("command_center")
end, { desc = "Laravel: Open Command Center" })

map("n", "<leader>lu", function()
    Laravel.commands.run("hub")
end, { desc = "Laravel Artisan Hub" })

-- Laravel resource navigation
map("n", "gf", function()
    local ok, resource = pcall(function()
        return Laravel.app("gf").cursorOnResource()
    end)

    if ok and resource then
        Laravel.commands.run("gf")
    else
        vim.cmd.normal({ "gf", bang = true })
    end
end, { desc = "Laravel: Go to resource" })
