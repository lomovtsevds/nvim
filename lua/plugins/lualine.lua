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
         { "mode",
         fmt = function(str)
           return "-- " .. str .. " --"
         end,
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
          path = 2, -- 0 = filename only, 1 = relative path, 2 = absolute path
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
          symbols = { error = " ", warn = " ", info = " ", hint = " " },
        },
        -- "encoding",
        "filetype",
      },
      lualine_y = { "progress" },
      lualine_z = { "location" },
    },
  },
}

