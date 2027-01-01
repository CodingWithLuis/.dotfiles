local telescope = require("telescope")
local builtin = require("telescope.builtin")
local actions = require("telescope.actions")

-- Trouble integration (Trouble v3+)
local open_with_trouble = require("trouble.sources.telescope").open

-- Custom file finders
local find_files_no_ignore = function()
    builtin.find_files({ no_ignore = true })
end

local find_files_with_hidden = function()
    builtin.find_files({
        hidden = true,
        no_ignore = true,
    })
end

-- Telescope configuration
telescope.setup({
    defaults = {
        prompt_prefix = " ",
        selection_caret = " ",

        get_selection_window = function()
            local wins = vim.api.nvim_list_wins()
            table.insert(wins, 1, vim.api.nvim_get_current_win())

            for _, win in ipairs(wins) do
                local buf = vim.api.nvim_win_get_buf(win)

                if vim.bo[buf].buftype == "" then
                    return win
                end
            end

            return 0
        end,

        mappings = {
            i = {
                ["<C-t>"] = open_with_trouble,
                ["<A-i>"] = find_files_no_ignore,
                ["<A-h>"] = find_files_with_hidden,
                ["<C-Down>"] = actions.cycle_history_next,
                ["<C-Up>"] = actions.cycle_history_prev,
                ["<C-f>"] = actions.preview_scrolling_down,
                ["<C-b>"] = actions.preview_scrolling_up,
            },

            n = {
                ["q"] = actions.close,
                ["<C-t>"] = open_with_trouble,
            },
        },
    },

    extensions = {
        fzf = {
            fuzzy = true,
            override_generic_sorter = true,
            override_file_sorter = true,
            case_mode = "smart_case",
        },
    },
})

-- Load FZF extension
telescope.load_extension("fzf")

-- Keymaps
local map = vim.keymap.set

-- Buffers
map("n", "<leader>,", "<cmd>Telescope buffers sort_mru=true sort_lastused=true<cr>",
    { desc = "Switch Buffer" })

map("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })
map("n", "<leader>fr", builtin.oldfiles, { desc = "Recent files" })

-- Find files
map("n", "<C-f>", builtin.find_files, { desc = "Find files" })

-- Git
map("n", "<C-g>", builtin.git_files, { desc = "Git files" })
map("n", "<leader>gc", builtin.git_commits, { desc = "Git commits" })
map("n", "<leader>gs", builtin.git_status, { desc = "Git status" })

-- Search
map("n", '<leader>s"', builtin.registers, { desc = "Registers" })
map("n", "<leader>sa", builtin.autocommands, { desc = "Auto Commands" })
map("n", "<leader>sb", builtin.current_buffer_fuzzy_find, { desc = "Buffer" })
map("n", "<leader>sc", builtin.command_history, { desc = "Command History" })
map("n", "<leader>sC", builtin.commands, { desc = "Commands" })
map("n", "<leader>sd", function()
    builtin.diagnostics({ bufnr = 0 })
end, { desc = "Document diagnostics" })
map("n", "<leader>sD", builtin.diagnostics, { desc = "Workspace diagnostics" })
map("n", "<leader>ht", builtin.help_tags, { desc = "Help Pages" })
map("n", "<leader>sH", builtin.highlights, { desc = "Search Highlight Groups" })
map("n", "<leader>km", builtin.keymaps, { desc = "Key Maps" })
map("n", "<leader>sM", builtin.man_pages, { desc = "Man Pages" })
map("n", "<leader>sm", builtin.marks, { desc = "Jump to Mark" })
map("n", "<leader>so", builtin.vim_options, { desc = "Options" })
map("n", "<leader>sR", builtin.resume, { desc = "Resume" })
map("n", "<leader>lg", builtin.live_grep, { desc = "Grep search" })

-- Treesitter
map("n", "<leader>ts", builtin.treesitter, {
    desc = "Telescope Treesitter",
})

-- Search project
map("n", "<leader>ps", function()
    builtin.grep_string({
        search = vim.fn.input("Grep > "),
    })
end, { desc = "Search on project" })

-- Dotfiles
map("n", "<leader>dd", function()
    builtin.git_files({
        prompt_title = "Dotfiles",
        cwd = vim.fn.expand("~/.dotfiles"),
        show_untracked = true,
    })
end, { desc = "Dotfiles" })

-- History
map("n", "<leader>ch", builtin.command_history, {
    desc = "Command History",
})

