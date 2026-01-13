return {
  "sindrets/diffview.nvim",
  dependencies = "nvim-lua/plenary.nvim",
  config = function()
    require("diffview").setup({
      enhanced_diff_hl = true, -- Better syntax highlighting in diffs
      view = {
        merge_tool = {
          layout = "diff3_mixed",
        },
      },
    })

    -- Keymaps for Diffview
    vim.keymap.set("n", "<leader>gd", "<cmd>DiffviewOpen<CR>", { desc = "Diffview Open" })
    vim.keymap.set("n", "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", { desc = "Current File History" })
    vim.keymap.set("n", "<leader>gq", "<cmd>DiffviewClose<CR>", { desc = "Diffview Close" })
  end,
}
