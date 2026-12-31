-- Hide inline argument and return type hints by default.  Toggle with <leader>uh.
return {
  "neovim/nvim-lspconfig",
  opts = {
    inlay_hints = { enabled = false },
  },
}
