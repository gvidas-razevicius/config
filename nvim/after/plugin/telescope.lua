local builtin = require('telescope.builtin')

require('telescope').setup {
  -- ignores mocks directories, useful when looking for implementations
  defaults = {
    file_ignore_patterns = {
      "mocks"
    },
    mappings = {
        i = {
            ["<C-r>"] = require("telescope.actions").to_fuzzy_refine,
        },
    },
  }
}

vim.keymap.set('n', '<C-p>', builtin.find_files, {})
vim.keymap.set("n", "<C-f>", function() builtin.live_grep({additional_args = { "--fixed-strings" }}) end, {})
vim.keymap.set('n', '<C-b>', builtin.buffers, {})

vim.keymap.set('n', '<leader>he', builtin.help_tags, {})
vim.keymap.set("n", "<leader>tr", ":Telescope resume<cr>")

vim.keymap.set("n", "<leader>ql", ':cope<cr>')
vim.keymap.set("n", "<leader>qd", ':cdo execute "norm @q" | update<cr><cr>')

vim.keymap.set("n", "gd", function() builtin.lsp_definitions({initial_mode = "normal"}) end, {})
vim.keymap.set("n", "gi", function() builtin.lsp_implementations({initial_mode = "normal"}) end, {})
vim.keymap.set("n", "gr", function() builtin.lsp_references({initial_mode = "normal", show_line = false, include_current_line = false }) end, {})
vim.keymap.set("n", "ge", function() builtin.diagnostics({initial_mode = "normal"}) end, {})

vim.keymap.set("n", "<leader>f", function() builtin.treesitter({initial_mode = "normal"}) end, {})
vim.keymap.set("n", "<leader>j", function() builtin.jumplist({initial_mode = "normal"}) end, {})

vim.keymap.set("n", "<leader>gst", function() builtin.git_status({initial_mode = "normal"}) end, {})

require('telescope').load_extension('fzf')

