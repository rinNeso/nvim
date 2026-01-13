return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  init = function()
    vim.o.timeout = true
    vim.o.timeoutlen = 100 -- Decrease this to 200 or 100 if you want the menu to appear faster
  end,
  config = function()
    local wk = require("which-key")
    wk.setup({
      plugins = {
        marks = true,     -- shows a list of your marks on ' and `
        registers = true, -- shows your registers on " in NORMAL or <C-r> in INSERT mode
        -- the presets plugin, adds help for a bunch of default keybindings in Neovim
        -- No actual key bindings are created
        presets = {
          operators = true,    -- adds help for operators like d, y, ...
          motions = true,      -- adds help for motions
          text_objects = true, -- help for text objects triggered after entering an operator
          windows = true,      -- default bindings on <c-w>
          nav = true,          -- misc bindings to work with windows
          z = true,            -- bindings for folds, spelling and others prefixed with z
          g = true,            -- bindings for prefixed with g
        },
      },
    })

    -- Add a keymap to browse all mappings
    vim.keymap.set("n", "<leader>?", function()
      wk.show({ global = false })
    end, { desc = "Buffer Local Keymaps (which-key)" })
    
    -- Optional: register group names for your existing mappings
    wk.add({
      { "<leader>f", group = "Find (Telescope)" },
      { "<leader>l", group = "LSP" },
      { "<leader>g", group = "Git" },
    })
  end,
}
