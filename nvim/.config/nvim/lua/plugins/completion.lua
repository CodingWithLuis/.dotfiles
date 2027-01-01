local cmp = require('cmp')
local ls = require('luasnip')

cmp.setup({
    snippet = {
        expand = function(args)
            ls.lsp_expand(args.body)
        end,
    },

    completion = {
        completeopt = 'menu,menuone,noselect',
    },

    sources = cmp.config.sources({
        { name = 'nvim_lsp' },
        { name = 'luasnip' },
    }, {
        { name = 'path' },
        { name = 'buffer' },
    }),

    mapping = {
  -- Confirm completion using Enter
    ['<CR>'] = cmp.mapping.confirm({
        select = true,
    }),
        -- Next completion / snippet placeholder
        ['<Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_next_item({
                    behavior = cmp.SelectBehavior.Select,
                })
            elseif ls.expand_or_locally_jumpable() then
                ls.expand_or_jump()
            else
                fallback()
            end
        end, { 'i', 's' }),

        -- Previous completion / snippet placeholder
        ['<S-Tab>'] = cmp.mapping(function(fallback)
            if cmp.visible() then
                cmp.select_prev_item({
                    behavior = cmp.SelectBehavior.Select,
                })
            elseif ls.locally_jumpable(-1) then
                ls.jump(-1)
            else
                fallback()
            end
        end, { 'i', 's' }),

        -- Manually trigger completion
        ['<C-Space>'] = cmp.mapping.complete(),

        -- Cancel completion
        ['<C-e>'] = cmp.mapping.abort(),
    },

    experimental = {
        ghost_text = false,
    },
})
