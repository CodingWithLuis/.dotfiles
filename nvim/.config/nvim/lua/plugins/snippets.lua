local ls = require('luasnip')

-- Load VSCode-compatible snippets
require('luasnip.loaders.from_vscode').lazy_load()

ls.config.set_config({
    history = true,
    update_events = 'TextChanged,TextChangedI',
    enable_autosnippets = true,
})

