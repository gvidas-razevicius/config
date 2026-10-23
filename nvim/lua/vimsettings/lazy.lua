local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable",
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    {
        'windwp/nvim-autopairs',
    },

    'AndrewRadev/splitjoin.vim',

    'rhysd/conflict-marker.vim',

    'lewis6991/gitsigns.nvim',

    {
        "rebelot/kanagawa.nvim",
        lazy = false,
        priority = 1000,
    },

    'tpope/vim-commentary',

    'easymotion/vim-easymotion',

    'tpope/vim-repeat',

    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
            "MunifTanjim/nui.nvim",
        }
    },

    {
        'vim-test/vim-test',
        dependencies = { "preservim/vimux" },
    },

    {
        'ruifm/gitlinker.nvim',
        dependencies = {
            'nvim-lua/plenary.nvim'
        },
    },

    'christoomey/vim-tmux-navigator',

    'arkav/lualine-lsp-progress',

    'kyazdani42/nvim-web-devicons',

    'ryanoasis/vim-devicons',

    'tpope/vim-surround',

    {
        "nvim-telescope/telescope-fzf-native.nvim",
        build = "make",
    },

    {
        'nvim-telescope/telescope.nvim',
        dependencies = {
            'nvim-lua/plenary.nvim',
        },
    },

    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },

    {
        'nvim-treesitter/nvim-treesitter',
        lazy = false,
        build = ':TSUpdate'
    },

    {
        'neovim/nvim-lspconfig',
        dependencies = {
            -- LSP Support
            'williamboman/mason.nvim',
            'williamboman/mason-lspconfig.nvim',
        },
    },

    {
        "L3MON4D3/LuaSnip",
        dependencies = { "rafamadriz/friendly-snippets" },
        config = function()
            require("luasnip.loaders.from_vscode").lazy_load()

            local ls = require("luasnip")
            local iferr = ls.snippet("iferr", {
                ls.text_node({ "if err != nil {", "\treturn " }),
                ls.insert_node(1, "err"),
                ls.text_node({ "", "}" }),
            })
            ls.add_snippets("go", { iferr })

            vim.api.nvim_create_autocmd("FileType", {
                pattern = "go",
                callback = function()
                    vim.keymap.set("n", "<leader>if", function()
                        local row = vim.api.nvim_win_get_cursor(0)[1]
                        local indent = vim.api.nvim_get_current_line():match("^(%s*)")
                        vim.api.nvim_buf_set_lines(0, row, row, false, { indent })
                        vim.api.nvim_win_set_cursor(0, { row + 1, #indent })
                        vim.cmd("startinsert!")
                        vim.schedule(function() ls.snip_expand(iferr) end)
                    end, { buffer = true, desc = "Insert if err != nil block" })
                end,
            })
        end,
    },

    {
        "saghen/blink.cmp",
        version = "*",
        dependencies = {
            { "xzbdmw/colorful-menu.nvim", opts = {} },
            "L3MON4D3/LuaSnip",
        },
        opts = {
            keymap = {
                preset = "none",
                ["<C-return>"] = { "select_and_accept" },
                ["<C-j>"] = { "select_next", "fallback" },
                ["<C-k>"] = { "select_prev", "fallback" },
                ["<C-e>"] = { "hide", "fallback" },
                ["<C-space>"] = { "show" },
            },
            snippets = {
                preset = "luasnip",
            },
            sources = {
                default = { "lsp", "snippets", "buffer" },
            },
            completion = {
                menu = {
                    border = "none",
                    draw = {
                        treesitter = { "lsp" },
                        components = {
                            label = {
                                text = function(ctx)
                                    return require("colorful-menu").blink_components_text(ctx)
                                end,
                                highlight = function(ctx)
                                    return require("colorful-menu").blink_components_highlight(ctx)
                                end,
                            },
                        },
                    },
                },
                documentation = {
                    auto_show = true,
                    window = { border = "none" },
                },
            },
        },
    },

    "nvim-treesitter/nvim-treesitter-textobjects",

    'ray-x/go.nvim',

    "windwp/nvim-autopairs",

    "zbirenbaum/copilot.lua",

    "zbirenbaum/copilot-cmp",

    {
        'smoka7/hop.nvim',
        version = "*",
        opts = {
            keys = 'etovxqpdygfblzhckisuran'
        }
    },
})
