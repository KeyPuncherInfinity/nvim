-- map the :Explore nvim command to the the key combination C-Space in normal mode
vim.keymap.set('n', '<C-Space>', ':Explore<CR>', { noremap = true, silent = true })

-- Map the CTRL + s key combination to save the current file in normal mode
vim.keymap.set('n', '<C-s>', ':w<CR>', { noremap = true, silent = true })

-- map a key to open a vertical split in normal mode
vim.keymap.set('n', '<C-n>', ':vs<CR>', { noremap = true, silent = true })
-- map a key to open a horizontal split in normal mode
vim.keymap.set('n', '<C-b>', ':sp<CR>', { noremap = true, silent = true })
