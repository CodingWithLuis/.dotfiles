local vue_language_server_path = vim.fn.expand(
    "$HOME/.nvm/versions/node/$(node -v)/lib/node_modules/@vue/language-server"
)

-- Alternatively, obtain the global npm package location:
local npm_root = vim.fn.systemlist("npm root -g")[1]

vue_language_server_path = npm_root .. "/@vue/language-server/node_modules/@vue/language-server"

local vue_plugin = {
    name = "@vue/typescript-plugin",
    location = vue_language_server_path,
    languages = { "vue" },
    configNamespace = "typescript",
    enableForWorkspaceTypeScriptVersions = true,
}

vim.lsp.config("vtsls", {
    cmd = { "vtsls", "--stdio" },

    filetypes = {
        "javascript",
        "javascriptreact",
        "javascript.jsx",
        "typescript",
        "typescriptreact",
        "typescript.tsx",
        "vue",
    },

    root_markers = {
        "package.json",
        "tsconfig.json",
        "jsconfig.json",
        ".git",
    },

    settings = {
        vtsls = {
            tsserver = {
                globalPlugins = {
                    vue_plugin,
                },
            },
            autoUseWorkspaceTsdk = true,
        },

        typescript = {
            updateImportsOnFileMove = {
                enabled = "always",
            },
            inlayHints = {
                parameterNames = { enabled = "literals" },
                parameterTypes = { enabled = true },
                variableTypes = { enabled = true },
            },
        },
    },
})

vim.lsp.enable("vtsls")
