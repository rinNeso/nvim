return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("lualine").setup({
      options = {
        theme = "auto", -- Automatically picks a theme that fits your colorscheme
        globalstatus = true, -- helper to have one statusline for all split windows
      },
      -- By default, lualine includes the 'branch' component in sections.lualine_b
    })
  end,
}
