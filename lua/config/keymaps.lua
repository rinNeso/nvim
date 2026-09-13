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

-- ── Arrows off in normal/visual ─────────────────────────────────────────
-- A cheatsheet teaches recognition; removing the fallback is what builds
-- the reflex. Insert mode is deliberately untouched, so small corrections
-- while typing still work and this only bites where motions actually matter.
local arrows = { Up = 'k', Down = 'j', Left = 'h', Right = 'l' }

for key, motion in pairs(arrows) do
  vim.keymap.set({ 'n', 'v' }, '<' .. key .. '>', function()
    vim.notify('arrows off  ->  use  ' .. motion, vim.log.levels.WARN)
  end, { desc = 'arrow disabled (use ' .. motion .. ')' })
end

-- ...except in buffers where there is no vim motion to learn: file tree,
-- help, quickfix, plugin managers. Buffer-local maps win over global ones.
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'NvimTree', 'help', 'qf', 'lazy', 'mason', 'checkhealth',
              'TelescopePrompt', 'gitcommit', 'fugitive' },
  callback = function(ev)
    for key, _ in pairs(arrows) do
      vim.keymap.set({ 'n', 'v' }, '<' .. key .. '>', '<' .. key .. '>',
        { buffer = ev.buf, remap = false, desc = 'arrow allowed here' })
    end
  end,
})
