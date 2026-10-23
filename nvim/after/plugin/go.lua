require('go').setup()

-- Keymaps

-- Create if error statement
vim.keymap.set("n", "<leader>if", '<Cmd>GoIfErr<cr><Up><Up>')

-- Fill in struct given the type
vim.keymap.set("n", "<leader>fst", '<Cmd>GoFillStruct<cr>')

-- Fill in switch
vim.keymap.set("n", "<leader>fsw", '<Cmd>GoFillSwitch<cr>')

-- Add docstring
vim.keymap.set("n", "<leader>cmt", '<Cmd>GoCmt<cr>')

-- Add tags
vim.keymap.set("n", "<leader>at", '<Cmd>GoAddTag -transform camelcase json<cr>')

-- Remove tags
vim.keymap.set("n", "<leader>rt", '<Cmd>GoRmTag<cr>')

-- Go to test file
vim.keymap.set("n", "<leader>gt", '<Cmd>GoAltV<cr>')

-- Go to test file and if there isn't one create it.
vim.keymap.set("n", "<leader>gtc", '<Cmd>GoAltV!<cr>')

vim.keymap.set('n', '<leader>dd', '<Cmd>GoDebug<cr>')
vim.keymap.set('n', '<leader>ds', '<Cmd>GoDbgStop<cr>')
