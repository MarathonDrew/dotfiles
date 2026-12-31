-- Replace the LazyVim logo on the start screen with custom ASCII art
local art = [[
      _                         
     ( )                        
      H                         
      H                         
     _H_                        
  .-'-.-'-.                     
 /         \                    
|           |                   
|   .-------'._                 
|  / /  '.' '. \                
|  \ \ @   @ / /                
|   '---------'                 
|    _______|                   
|  .'-+-+-+|                    
|  '.-+-+-+|     Bite my shiny metal ass 
|    """""" |                   
'-.__   __.-'                   
     """                        
]]

-- snacks centers each header line on its own, so pad them all to the same
-- width to keep the drawing from shearing apart
local function pad(text)
  local lines = vim.split((text:gsub("\n$", "")), "\n")
  local width = 0
  for i, line in ipairs(lines) do
    lines[i] = line:gsub("%s+$", "")
    width = math.max(width, vim.api.nvim_strwidth(lines[i]))
  end
  for i, line in ipairs(lines) do
    lines[i] = line .. (" "):rep(width - vim.api.nvim_strwidth(line))
  end
  return table.concat(lines, "\n")
end

return {
  "folke/snacks.nvim",
  opts = {
    dashboard = {
      preset = {
        header = pad(art),
      },
    },
  },
}
