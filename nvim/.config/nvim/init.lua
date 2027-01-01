vim.g.VimuxHeight = 35

-- Folding
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "nvim_treesitter#foldexpr()"
vim.opt.foldenable = false

-- Keymap: Spanish and English spelling
vim.keymap.set("n", "<leader>ms", function()
    vim.opt.spelllang = { "en", "es" }
    vim.opt.spell = true
    vim.notify("Spell language set to Spanish and English")
end, { desc = "[P] Spelling language Spanish and English" })

-- General keymaps and options
require("config.keymaps")
require("config.treesitter")

-- Native plugin manager
vim.pack.add({
    "https://github.com/luisiacc/gruvbox-baby",
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/nvim-lualine/lualine.nvim",
    "https://github.com/stevearc/oil.nvim",
    "https://github.com/nvim-treesitter/nvim-treesitter",
    "https://github.com/windwp/nvim-autopairs",
    "https://github.com/lewis6991/gitsigns.nvim",
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/folke/trouble.nvim",
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
    "https://github.com/aserowy/tmux.nvim",
    "https://github.com/stevearc/conform.nvim",
    "https://github.com/lukas-reineke/indent-blankline.nvim",
    "https://github.com/nvimdev/lspsaga.nvim",
    "https://github.com/gbprod/phpactor.nvim",
    "https://github.com/rachartier/tiny-code-action.nvim",
    'https://github.com/nvim-lua/plenary.nvim', { src = 'https://github.com/ThePrimeagen/harpoon', version = 'harpoon2', },
    {
        src = 'https://github.com/L3MON4D3/LuaSnip',
        build = 'make install_jsregexp',
    },
    'https://github.com/rafamadriz/friendly-snippets',
    'https://github.com/onecentlin/laravel5-snippets-vscode',
    'https://github.com/hrsh7th/nvim-cmp',
    'https://github.com/hrsh7th/cmp-nvim-lsp',
    'https://github.com/hrsh7th/cmp-buffer',
    'https://github.com/hrsh7th/cmp-path',
    'https://github.com/saadparwaiz1/cmp_luasnip',
    'https://github.com/RicardoRamirezR/blade-nav.nvim',
    'https://github.com/crispgm/nvim-go',
    'https://github.com/ThePrimeagen/refactoring.nvim',
    'https://github.com/kylechui/nvim-surround',
    'https://github.com/jiaoshijie/undotree',
    'https://github.com/dhruvasagar/vim-table-mode'
})

vim.pack.add(require("plugins.specs"))

require('plugins.lualine')
require('plugins.nvim-autopairs')
require('plugins.gitsigns')
require('plugins.mason')
require('plugins.trouble')
require("plugins.telescope")
require("plugins.tmux")
require("plugins.laravel")
require("plugins.conform")
require("plugins.indent-blankline")
require("plugins.lspsaga")
require("plugins.phpactor")
require("plugins.tiny-code-action")
require("plugins.harpoon")
require("plugins.snippets")
require("plugins.completion")
require("plugins.blade-nav")
require('config.lsp.vtsls')
require('config.lsp.emmetls')
require('config.markdownCompile')
require('plugins.refactoring')
require('plugins.surround')
require('plugins.undotree')

-- Colorscheme
vim.g.gruvbox_baby_transparent_mode = 1
vim.g.use_original_palette = true
vim.cmd [[colorscheme gruvbox-baby]]


-- Oil
require("oil").setup()

-- Treesitter
require("nvim-treesitter").install({
    "html",
    "blade",
    "json",
    "lua",
    "xml",
    "http",
    "graphql",
    "php",
    "javascript",
    "zig",
    "markdown",
    "markdown_inline",
    "python",
    "typescript",
    "vim",
    "vue",
})

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)

        if not client or client.name ~= "phpactor" then
            return
        end

        local opts = { buffer = args.buf, silent = true }

        local mappings = {
            ["gd"] = vim.lsp.buf.definition,
            ["gD"] = vim.lsp.buf.declaration,
            ["gi"] = vim.lsp.buf.implementation,
            ["gr"] = vim.lsp.buf.references,
            ["gy"] = vim.lsp.buf.type_definition,
            ["K"] = vim.lsp.buf.hover,
            ["<leader>rn"] = vim.lsp.buf.rename,
            ["<leader>ds"] = vim.lsp.buf.document_symbol,
            ["<leader>ws"] = vim.lsp.buf.workspace_symbol,
            ["<leader>gs"] = vim.lsp.buf.signature_help,
        }

        for key, callback in pairs(mappings) do
            vim.keymap.set("n", key, callback, opts)
        end

        if client:supports_method("textDocument/inlayHint") then
            vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
        end
    end,
})

local capabilities = require('cmp_nvim_lsp').default_capabilities()

vim.lsp.config('*', {
    capabilities = capabilities,
})

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('my.lsp'),
    callback = function(ev)
        local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
        if client:supports_method('textDocument/completion') then
            -- vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
            vim.o.autocomplete = false
        end
    end,
})


vim.diagnostic.config({
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN]  = " ",
            [vim.diagnostic.severity.HINT]  = "󰌵 ",
            [vim.diagnostic.severity.INFO]  = " ",
        }
    },
    severity_sort = true,
})

-- LSP
vim.lsp.enable('lua_ls')
vim.lsp.enable('laravel_ls')
vim.lsp.enable('phpactor')
vim.lsp.enable('jsonls')
vim.lsp.enable('texlab')
vim.lsp.enable('tailwindcss')

vim.lsp.config("gopls", {
    cmd = { "gopls" },
    filetypes = { "go", "gomod", "gowork", "gotmpl" },
    root_markers = { "go.work", "go.mod", ".git" },
})

vim.lsp.enable("gopls")

vim.lsp.enable('vue_ls')

--local emmet_config = require('lsp.emmetls')
--vim.lsp.config.emmet_ls = emmet_config
vim.lsp.enable('emmet_ls')

vim.lsp.enable('csharp_ls')
vim.lsp.enable('eslint')
vim.lsp.enable('twiggy_language_server')

vim.filetype.add({
    pattern = { ['.*%.blade%.php'] = 'blade' }
})

local cmp = require('cmp')
cmp.setup.filetype('TelescopePrompt', {
    enabled = false,
})
