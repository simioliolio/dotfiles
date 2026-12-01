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
          win = {
            list = {
              keys = {
                -- open in the editor pane, keep the cursor in the explorer
                ["<C-e>"] = function(picker, item)
                  if not item then
                    return
                  end
                  if item.dir then
                    return require("snacks.picker.source.explorer").actions.confirm(picker, item)
                  end
                  vim.api.nvim_win_call(picker.main, function()
                    Snacks.picker.actions.jump(picker, item, {})
                  end)
                end,
              },
            },
          },
        },
      },
    },
  },
}
