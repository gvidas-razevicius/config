vim.keymap.set("n", "<F6>", '<Cmd>set spell!<CR><Bar>:echo "Spell Check: " . strpart("OffOn", 3 * &spell, 3)<cr>')

vim.keymap.set("c", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- When in lookup make the find be in the center of the window
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "<leader>s", ":wa<cr>")

-- Get filepath of the curernt buffer
vim.keymap.set("n", "<leader>fp", ':let @+=expand("%:.")<cr>')

-- Close buffer
vim.keymap.set("n", "<C-c>", ':bp | bd #<cr>')

vim.keymap.set("n", "<leader>o", 'o<Esc>0"_D')
vim.keymap.set("n", "<leader>O", 'O<Esc>0"_D')

-- Paste, replace and delete without replacing buffer
vim.keymap.set("x", "<leader>p", [["_dP]])
vim.keymap.set("n", "<leader>r", 'viw"_dP')
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]])

-- Search and replace
vim.keymap.set("n", "<leader>sr", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

-- Move page without moving cursor
vim.keymap.set("n", "<S-Up>", "<C-y>")
vim.keymap.set("n", "<S-Down>", "<C-e>")

-- Move cursor by word using ALT
vim.keymap.set("n", "<A-right>", "w")
vim.keymap.set("n", "<A-left>", "b")

-- New line with space above and below
vim.keymap.set("n", "<leader>nl", 'O<cr>')

-- Disable arrow keys
vim.keymap.set("", "<up>", "<nop>", { noremap = true })
vim.keymap.set("", "<down>", "<nop>", { noremap = true })
vim.keymap.set("", "<left>", "<nop>", { noremap = true })
vim.keymap.set("", "<right>", "<nop>", { noremap = true })

-- Don't count } as jumps
vim.keymap.set('n', '}', function()
    vim.cmd('execute "keepjumps norm! " .. v:count1 .. "}"')
end, { noremap = true, silent = true })

vim.keymap.set('n', '{', function()
    vim.cmd('execute "keepjumps norm! " .. v:count1 .. "{"')
end, { noremap = true, silent = true })
