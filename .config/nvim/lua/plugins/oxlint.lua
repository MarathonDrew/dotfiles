-- Show oxlint problems in repos that have an .oxlintrc.json, using the repo's own oxlint
return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      oxlint = { mason = false },
    },
  },
}
