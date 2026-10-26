return {
    'nvim-telescope/telescope.nvim',
    version = '*', -- latest release; 0.1.x breaks on treesitter's main branch
    dependencies = { 
      'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' }
    },
    config = function()
      require('telescope').setup({})
      local builtin = require('telescope.builtin')
      vim.keymap.set('n', '<space>ff', builtin.find_files, { desc = 'Find files' })
      vim.keymap.set('n', '<C-p>', builtin.git_files, { desc = 'Git files' })
    end
}
