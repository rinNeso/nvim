local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- This line tells lazy to import every file in lua/plugins/*.lua
-- No plugin here needs LuaRocks; with it on, a plugin that ships a rockspec
-- (oxocarbon does) tries and fails a LuaRocks build on every startup.
require("lazy").setup("plugins", { rocks = { enabled = false } })
