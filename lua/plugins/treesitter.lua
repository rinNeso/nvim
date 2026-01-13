return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    dependencies = { 
        "windwp/nvim-ts-autotag" 
    },
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "vue", "javascript", "typescript", "html", "css", "scss" },
        highlight = { enable = true },
        autotag = { enable = true },
      })
    end,
}
