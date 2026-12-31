-- Tokyo Night: transparent background, with brighter diff colors than the defaults
return {
  "folke/tokyonight.nvim",
  opts = {
    transparent = true,
    styles = {
      sidebars = "transparent",
      floats = "transparent",
    },
    on_highlights = function(hl)
      hl.LineNrBelow = { fg = "#dddddd" }
      hl.LineNrAbove = { fg = "#dddddd" }
      hl.DiffAdd = { bg = "#2d5b3f" }
      hl.DiffDelete = { bg = "#6b2d3a" }
      hl.DiffChange = { bg = "#2e3a5c" }
      hl.DiffText = { bg = "#4a6aa8" }
      -- Diffview: faint line color plus a brighter color on the changed words
      hl.DiffOldLine = { bg = "#3f2329" }
      hl.DiffOldText = { bg = "#a33a4c" }
      hl.DiffNewLine = { bg = "#223b2b" }
      hl.DiffNewText = { bg = "#3f8a5a" }
    end,
  },
}
