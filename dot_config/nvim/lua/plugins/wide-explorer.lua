-- Widen the Snacks file explorer (<leader>e). The default `sidebar` layout
-- preset is a fixed 40 columns, which truncates long filenames.
-- 0.5 = half the editor width; min_width keeps it usable on narrow windows.
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          layout = {
            preset = "sidebar",
            preview = false,
            layout = { width = 0.5, min_width = 50 },
          },
        },
      },
    },
  },
}
