-- Scratch pad as plain notes: always markdown, one per project, no suggestions
return {
  "folke/snacks.nvim",
  opts = {
    scratch = {
      ft = "markdown",
      filekey = { branch = false },
      win = { b = { completion = false } },
    },
  },
}
