return {
  "ThePrimeagen/harpoon",
  init = function()
    -- open harpooned files when nvim starts with no file arguments
    vim.api.nvim_create_autocmd("StdinReadPre", {
      callback = function()
        vim.g.started_with_stdin = true
      end,
    })
    vim.api.nvim_create_autocmd("VimEnter", {
      nested = true,
      callback = function()
        if vim.fn.argc() > 0 or vim.g.started_with_stdin then
          return
        end
        local list = require("harpoon"):list()
        -- reverse order so harpoon file 1 ends up in front
        for i = list:length(), 1, -1 do
          local item = list:get(i)
          if item and vim.fn.filereadable(item.value) == 1 then
            vim.cmd.edit(vim.fn.fnameescape(item.value))
          end
        end
      end,
    })
  end,
  keys = {
    { "<leader>H", false },
    {
      "<leader>a",
      function()
        require("harpoon"):list():add()
      end,
      desc = "Harpoon File",
    },
    {
      "<leader>h",
      function()
        local list = require("harpoon"):list()
        local function get_items()
          local items = {}
          for i = 1, list:length() do
            local item = list:get(i)
            if item then
              table.insert(items, {
                text = item.value,
                file = item.value,
                pos = { item.context.row, item.context.col },
                slot = i,
              })
            end
          end
          table.sort(items, function(a, b)
            return a.text < b.text
          end)
          return items
        end
        local items = get_items()
        Snacks.picker({
          title = "Harpoon",
          finder = get_items,
          format = "file",
          focus = "list",
          win = { list = { keys = { ["dd"] = "harpoon_remove" } } },
          actions = {
            harpoon_remove = function(picker, item)
              list:remove_at(item.slot)
              picker:find()
            end,
          },
          -- Preview beside the list when 80 columns of code fit, otherwise below it
          layout = function()
            local layout = {
              backdrop = false,
              width = 0.9,
              height = 0.9,
              border = true,
              title = "{title}",
              title_pos = "center",
            }
            if math.floor(vim.o.columns * 0.9) >= 90 + 50 then
              layout.box = "horizontal"
              layout[1] = { win = "list", border = "none" }
              layout[2] = { win = "preview", title = "{preview}", border = "left", width = 90 }
            else
              layout.box = "vertical"
              -- one row per file. A height of 1 would mean full height, so use at least 2
              layout[1] = { win = "list", height = math.max(#items, 2), border = "none" }
              layout[2] = { win = "preview", title = "{preview}", border = "top" }
            end
            return { layout = layout }
          end,
          confirm = function(picker, item)
            picker:close()
            list:select(item.slot)
          end,
        })
      end,
      desc = "Harpoon Picker",
    },
  },
}
