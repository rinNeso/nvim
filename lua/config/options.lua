vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.incsearch = true
vim.opt.scrolloff = 8

-- Enable the popup menu for command completion
vim.opt.wildoptions = 'pum'
vim.opt.pumblend = 20 -- Optional: Adds transparency (0-100)

-- Force line numbers to appear when entering a standard buffer
vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    -- Only enable for actual files, not for special buffers like NvimTree
    if vim.bo.filetype ~= "NvimTree" and vim.bo.filetype ~= "" then
      vim.opt_local.number = true
      vim.opt_local.relativenumber = true -- Optional
    end
  end,
})
