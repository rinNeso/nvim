-- General Keymaps (Plugin specific maps go in plugin files)
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('n', '<C-d>', '<C-d>zz')
vim.keymap.set('n', '<C-u>', '<C-u>zz')
vim.keymap.set('v', 'J', ":m '>+1<CR>gv=gv")
vim.keymap.set('v', 'K', ":m '<-2<CR>gv=gv")

-- Easier Window Navigation
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to left window' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to lower window' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to upper window' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to right window' })

-- Smart Tree Toggle
vim.keymap.set("n", "<leader>e", function()
  local api = require("nvim-tree.api")
  
  -- If the tree is not open, open it
  if not api.tree.is_visible() then
    api.tree.open()
  
  -- If the tree is open but we are NOT in it, simply focus it
  elseif vim.bo.filetype ~= "NvimTree" then
    api.tree.focus()
  
  -- If the tree is open AND we are inside it, close it
  else
    api.tree.close()
  end
end)
