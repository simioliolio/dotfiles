-- Keymaps are loaded on VeryLazy, after LazyVim's defaults are installed.
--
-- Intentionally empty: we're adopting LazyVim's keymaps.
-- Reference: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Put personal overrides here, or in a file under lua/plugins/.

-- Yank the current buffer's path into the system clipboard.
-- Returns a keymap callback; `modifier` is a :help filename-modifiers suffix.
local function yank_path(modifier, what)
  return function()
    local path = vim.fn.expand("%:" .. modifier)
    if path == "" then
      vim.notify("This buffer has no file name", vim.log.levels.WARN)
      return
    end
    vim.fn.setreg("+", path)
    vim.notify("Yanked " .. what .. ": " .. path, vim.log.levels.INFO)
  end
end

vim.keymap.set("n", "<leader>yp", yank_path(".", "relative path"), { desc = "Yank path (relative)" })
vim.keymap.set("n", "<leader>yP", yank_path("p", "absolute path"), { desc = "Yank path (absolute)" })
