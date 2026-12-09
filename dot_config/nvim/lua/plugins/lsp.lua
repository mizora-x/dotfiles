
return {
    {
        "williamboman/mason.nvim",
        -- build = ":MasonUpdate", -- :MasonUpdate updates registry contents
        -- setup は init ではなく opts/config で行う。init はプラグインのロード前に
        -- 実行され、プラグイン間の実行順も保証されないため、mason-lspconfig の
        -- init が先に走ると "mason.nvim has not been set up" 警告が出ていた。
        -- opts/config なら dependencies の順（mason → mason-lspconfig）で呼ばれる。
        opts = {
            ui = {
                icons = {
                    package_installed = "✓",
                    package_pending = "➜",
                    package_uninstalled = "✗"
                }
            }
        },
    },
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = {
            { 'hrsh7th/cmp-nvim-lsp' },
            { "williamboman/mason.nvim" },
            { "neovim/nvim-lspconfig" },
        },
        config = function()
            -- 全サーバー共通の capabilities を vim.lsp.config('*') で設定する。
            -- automatic_enable が setup 時にサーバーを有効化するので、その前に設定しておく。
            vim.lsp.config('*', {
                capabilities = require('cmp_nvim_lsp').default_capabilities(),
            })

            -- サーバー個別の設定が必要な場合はここに書く
            -- vim.lsp.config('bashls', { filetypes = { "sh", "zsh" } })

            -- mason でインストール済みのサーバーを自動で vim.lsp.enable する
            require("mason-lspconfig").setup({
                automatic_enable = true,
            })
        end,
    },
    {
        'hrsh7th/nvim-cmp',
        event = 'InsertEnter',
        dependencies = {
            'hrsh7th/cmp-buffer',
            'hrsh7th/cmp-cmdline',
            'hrsh7th/cmp-path',
            'hrsh7th/vim-vsnip',
            'hrsh7th/cmp-vsnip',
            'hrsh7th/cmp-emoji',
            'hrsh7th/cmp-nvim-lsp-signature-help',
            'onsails/lspkind.nvim',
        },
        config = function()
            local cmp = require('cmp')
            local lspkind = require('lspkind')
            cmp.setup({
                enabled = true,
                snippet = {
                    expand = function(args)
                        vim.fn["vsnip#anonymous"](args.body)
                    end,
                },
                window = {
                    completion = cmp.config.window.bordered(),
                    documentation = cmp.config.window.bordered(),
                },
                mapping = cmp.mapping.preset.insert({
                    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
                    ['<C-f>'] = cmp.mapping.scroll_docs(4),
                    ['<C-Space>'] = cmp.mapping.complete(),
                    ['<Tab>'] = cmp.mapping.select_next_item(),
                    ['<C-e>'] = cmp.mapping.abort(),
                    ['<CR>'] = cmp.mapping.confirm({ select = true }),
                }),
                formatting = {
                    format = lspkind.cmp_format({})
                },
                sources = cmp.config.sources({
                    { name = 'nvim_lsp' },
                    { name = 'vsnip' },
                    { name = 'emoji' },
                    { name = 'nvim_lsp_signature_help' },
                }, {
                    { name = 'buffer' },
                    { name = 'path' },
                }),
            })
            cmp.setup.cmdline(':', {
                mapping = cmp.mapping.preset.cmdline(),
                sources = cmp.config.sources({
                    { name = 'path' }
                }, {
                    { name = 'cmdline', keyword_length = 2 }
                })
            })
        end,
    },
    {
        'windwp/nvim-autopairs',
        event = "InsertEnter",
        opts = {} -- this is equalent to setup({}) function
    },
}

