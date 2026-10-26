-- nvim-treesitter's `main` branch (the old `master` is archived). It no longer
-- has `nvim-treesitter.configs`: parsers are installed with install(), and
-- highlighting is Neovim's own, started per buffer. Needs the tree-sitter CLI
-- and a C compiler to build parsers (macOS: `brew install tree-sitter-cli`).
local languages = { "vue", "javascript", "typescript", "html", "css", "scss" } -- Lua ships with Neovim

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      if ts.install then
        ts.install(languages)
      else
        -- Still on the archived master branch from an old lockfile.
        vim.notify("nvim-treesitter is out of date: run :Lazy sync", vim.log.levels.WARN)
      end
      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          -- Start highlighting wherever a parser exists; quietly skip the rest.
          pcall(vim.treesitter.start, args.buf)
        end,
      })
    end,
  },
  {
    -- Auto-close and rename HTML/Vue tags. Configured on its own now, not
    -- through the treesitter setup table.
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },
}
