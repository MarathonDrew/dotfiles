-- Status line: full file path, no clock
return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    -- 4th item is the file path. Length 0 shows the full path
    opts.sections.lualine_c[4] = { LazyVim.lualine.pretty_path({ length = 0 }) }
    opts.sections.lualine_z = {}
  end,
}
