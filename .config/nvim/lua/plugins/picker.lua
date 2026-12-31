-- Preview fits 80 columns of code, plus line numbers and border
local preview_width = 90
local min_list_width = 50

-- Preview beside the results when it fits, otherwise below them
local function stacked()
  local width = math.floor(vim.o.columns * 0.8)
  if width >= preview_width + min_list_width then
    return {
      layout = {
        box = "horizontal",
        width = 0.8,
        height = 0.8,
        {
          box = "vertical",
          border = true,
          title = "{title} {live} {flags}",
          { win = "input", height = 1, border = "bottom" },
          { win = "list", border = "none" },
        },
        { win = "preview", title = "{preview}", border = true, width = preview_width },
      },
    }
  end
  return { preset = "vertical", layout = { width = 0.8, min_width = 0, min_height = 0 } }
end

return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        -- show hidden files (names starting with a dot) in file search
        files = { hidden = true, layout = stacked },
        git_files = { layout = stacked },
        recent = { layout = stacked },
        lsp_references = { layout = stacked },
        lsp_definitions = { layout = stacked },
        lsp_implementations = { layout = stacked },
        lsp_type_definitions = { layout = stacked },
        -- no line snippet in grep results
        grep = { format = "filename", layout = stacked },
        grep_word = { format = "filename", layout = stacked },
      },
    },
  },
}
