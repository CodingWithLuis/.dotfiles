return {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function()
        require('nvim-treesitter').setup {
            install_dir = vim.fn.stdpath('data') .. '/site'
        }
        require('nvim-treesitter').install({ 'html', 'blade', 'json', 'lua', 'xml', 'http', 'graphql', 'php',
            'javascript', 'zig', 'markdown', 'markdown_inline', 'python', 'typescript', 'vim', 'vue' }):wait(300000)
    end
}
