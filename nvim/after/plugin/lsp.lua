vim.opt.signcolumn = 'yes'

require('mason').setup({})
require('mason-lspconfig').setup({
    automatic_enable = true,
})

vim.lsp.config("*", {
    capabilities = require('blink.cmp').get_lsp_capabilities(),
    settings = {
        gopls = {
            hints = {
                constantValues = true,
            },
            env = { GOFLAGS = "-tags=integration,gofuzz,developer,runtime" }
        },
        Lua = {
            diagnostics = {
                globals = { "vim" }
            }
        }
    },
})

vim.lsp.inlay_hint.enable()

vim.diagnostic.config({ virtual_text = true })

vim.api.nvim_set_keymap('n', '<leader>en', '<cmd>lua vim.diagnostic.goto_next()<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>ep', '<cmd>lua vim.diagnostic.goto_prev()<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>el', '<cmd>lua vim.diagnostic.open_float()<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<CR>', { noremap = true, silent = true })

vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = { "*.go", "*.lua", "*.ts" },
    callback = function()
        -- Ignore "No code actions available" notification
        local orignal = vim.notify
        vim.notify = function(msg, level, opts)
            if msg == 'No code actions available' then
                return
            end
            orignal(msg, level, opts)
        end

        vim.lsp.buf.format()
        vim.lsp.buf.code_action { context = { only = { 'source.organizeImports' } }, apply = true }
        vim.lsp.buf.code_action { context = { only = { 'source.fixAll' } }, apply = true }
    end
})

vim.opt.completeopt = { 'menu', 'menuone', 'noselect', 'popup' }
