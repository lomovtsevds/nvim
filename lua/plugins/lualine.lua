local cached_layout = ''
local is_checking = false

local function update_layout()
  if is_checking then return end
  is_checking = true

  vim.system({ 'swaymsg', '-t', 'get_inputs' }, { text = true }, function(obj)
    is_checking = false
    if obj.code == 0 and obj.stdout then
      local is_ru = obj.stdout:match('"xkb_active_layout_name"%s*:%s*"[^"]*Russian[^"]*"')
      local new_val = is_ru and '-- RUSSIAN --' or ''
      if new_val ~= cached_layout then
        cached_layout = new_val
        vim.schedule(function()
          require('lualine').refresh()
        end)
      end
    end
  end)
end

-- Запускаем проверку по таймеру раз в 300 мс (абсолютно не блокирует Neovim)
local timer = vim.uv.new_timer()
timer:start(0, 300, vim.schedule_wrap(update_layout))

return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = "VeryLazy",
  opts = {
    options = {
      theme = "auto",
      globalstatus = true, -- Single unified statusline across all splits
      component_separators = { left = "", right = "" },
      section_separators = { left = "", right = "◢" }, -- 
  
      disabled_filetypes = {
        statusline = { 
           -- "neo-tree", 
           "lazy" },
      },
    },
    sections = {
      lualine_a = {
        {
          "mode",
          fmt = function(str)
            return "-- " .. str .. " --"
          end,
          separator = { right = "" },
        },
        {
          function()
            return cached_layout
          end,
          -- Компонент полностью скрывается, когда раскладка не русская:
          cond = function()
            return cached_layout ~= ""
          end,
          color = { fg = "#ffffff", bg = "#d75f5f", gui = "bold" },
          separator = { right = "" },
        },
      },
      lualine_b = {
        { 
           "branch",
           icon = "",
        },
        {
          "diff",
          -- symbols = { added = " ", modified = " ", removed = " " },
          symbols = { added = "+", modified = "!", removed = "-" },
        },
      },
      lualine_c = {
        {
          "filename",
          path = 1, -- 0 = filename only, 1 = relative path, 2 = absolute path
          symbols = {
            modified = " ●",
            readonly = " ",
            unnamed = "[No Name]",
          },
        },
      },
      lualine_x = {
        {
            "diagnostics",
            -- sections = { "error", "warn" },
            update_in_insert = false,
            symbols = { error = " ", warn = " ", info = " ", hint = " " },
        },
        "encoding",
        "filetype",
      },
      lualine_y = { "progress" },
      lualine_z = { "location" },
    },
  },
}

