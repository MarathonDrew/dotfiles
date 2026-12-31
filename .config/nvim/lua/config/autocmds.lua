-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Color git conflict sections: ours in blue, base in soft blue, theirs in green
local conflict_ns = vim.api.nvim_create_namespace("conflict_highlight")

local function highlight_conflicts(buf)
  if vim.bo[buf].buftype ~= "" then
    return
  end
  vim.api.nvim_buf_clear_namespace(buf, conflict_ns, 0, -1)
  local section
  for i, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
    if line:match("^<<<<<<<") then
      section = "DiffText"
    elseif section and line:match("^|||||||") then
      section = "DiffChange"
    elseif section and line:match("^=======") then
      section = "DiffAdd"
    end
    if section then
      vim.api.nvim_buf_set_extmark(buf, conflict_ns, i - 1, 0, { line_hl_group = section })
    end
    if line:match("^>>>>>>>") then
      section = nil
    end
  end
end

vim.api.nvim_create_autocmd({ "BufEnter", "TextChanged", "InsertLeave" }, {
  callback = function(args)
    highlight_conflicts(args.buf)
  end,
})
highlight_conflicts(vim.api.nvim_get_current_buf())
