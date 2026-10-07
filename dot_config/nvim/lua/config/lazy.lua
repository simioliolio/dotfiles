local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out,                            "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    -- LazyVim itself + its default plugin set.
    {
      "LazyVim/LazyVim",
      import = "lazyvim.plugins",
      opts = {
        colorscheme = "catppuccin",
      },
    },
    -- Extras, on top of LazyVim's defaults.
    { import = "lazyvim.plugins.extras.editor.fzf" },        -- keep fzf-lua as the picker
    { import = "lazyvim.plugins.extras.editor.illuminate" }, -- highlight same-word refs
    { import = "lazyvim.plugins.extras.dap.core" },          -- debugger
    { import = "lazyvim.plugins.extras.lang.python" },       -- pyright/ruff + dap-python + neotest
    { import = "lazyvim.plugins.extras.lang.rust" },         -- rustaceanvim/rust-analyzer + crates.nvim
    { import = "lazyvim.plugins.extras.lang.kotlin" },       -- kotlin_language_server
    { import = "lazyvim.plugins.extras.util.chezmoi" },      -- :ChezmoiEdit + chezmoi picker
    -- Our own plugins / overrides.
    { import = "plugins" },
  },
  defaults = {
    -- Let LazyVim decide what to lazy-load; our own plugins load at startup.
    lazy = false,
    version = false,
  },
  install = { colorscheme = { "catppuccin", "habamax" } },
  checker = { enabled = true, notify = false },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip",
        "tarPlugin",
        "tohtml",
        "tutor",
        "zipPlugin",
      },
    },
  },
})
