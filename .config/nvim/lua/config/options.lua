-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- hide the code location (current function or class) in the status line
vim.g.trouble_lualine = false

-- Use the git folder as the project root, not each package in a monorepo
vim.g.root_spec = { { ".git" }, "cwd" }

-- Show empty diff lines as plain color, without slashes
vim.opt.fillchars:append({ diff = " " })

-- Highlight whole changed words within a line, not single characters
vim.opt.diffopt:remove("inline:char")
vim.opt.diffopt:append("inline:word")
