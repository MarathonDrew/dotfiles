local new_file_ns = vim.api.nvim_create_namespace("diffview_new_file")

local function clear_new_file_highlight()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    vim.api.nvim_buf_clear_namespace(buf, new_file_ns, 0, -1)
  end
end

return {
  "sindrets/diffview.nvim",
  cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
  opts = {
    view = {
      default = { layout = "diff2_horizontal" },
      file_history = { layout = "diff2_horizontal" },
      merge_tool = { layout = "diff1_plain" },
    },
    file_panel = {
      win_config = { width = 50 },
    },
    hooks = {
      -- Color the old side red and the new side green
      diff_buf_win_enter = function(_, _, ctx)
        if ctx.symbol == "a" then
          vim.opt_local.winhighlight =
            "DiffAdd:DiffDelete,DiffChange:DiffOldLine,DiffText:DiffOldText,DiffTextAdd:DiffOldText"
        elseif ctx.symbol == "b" then
          vim.opt_local.winhighlight = "DiffChange:DiffNewLine,DiffText:DiffNewText,DiffTextAdd:DiffNewText"
        end
      end,
      -- Show brand new files in one pane, all green, instead of next to an empty one
      view_opened = function(view)
        local Diff1 = require("diffview.scene.layouts.diff_1").Diff1
        view.emitter:on("file_open_pre", function(_, entry)
          clear_new_file_highlight()
          if (entry.status == "A" or entry.status == "?") and not entry.layout:instanceof(Diff1) then
            entry:convert_layout(Diff1)
          end
        end)
        view.emitter:on("file_open_post", function(_, entry)
          if entry.layout:instanceof(Diff1) then
            local buf = entry.layout.b.file.bufnr
            vim.api.nvim_buf_set_extmark(buf, new_file_ns, 0, 0, {
              end_row = vim.api.nvim_buf_line_count(buf),
              hl_group = "DiffAdd",
              hl_eol = true,
            })
          end
        end)
      end,
      view_closed = function()
        clear_new_file_highlight()
      end,
    },
  },
  keys = {
    { "<leader>do", "<cmd>DiffviewOpen<cr>", desc = "Diffview Open" },
    { "<leader>dc", "<cmd>DiffviewClose<cr>", desc = "Diffview Close" },
    { "<leader>dh", "<cmd>DiffviewFileHistory %<cr>", desc = "Diffview File History" },
  },
}
