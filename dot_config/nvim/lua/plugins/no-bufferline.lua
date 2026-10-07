-- Kill the bufferline tab bar. Buffer navigation is handled by LazyVim's
-- buffer-history find (<leader>,) instead of a persistent top strip.
return {
  { "akinsho/bufferline.nvim", enabled = false },
}
