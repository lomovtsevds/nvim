return {
  "folke/which-key.nvim",
  event = "VeryLazy", -- Загружается после старта UI, не замедляя запуск Neovim
  opts = {
    preset = "classic", -- Варианты: "classic", "modern", "helix"
    delay = 300, -- Задержка в мс перед появлением окна подсказок

    icons = {
      mappings = true, -- Иконки рядом с командами (требует Nerd Font)
    },

    -- Регистрация групп (префиксов), чтобы в меню были красивые названия вместо "+prefix"
    spec = {
      { "<leader>f", group = "Find" },
      { "<leader>g", group = "Git" },
      -- { "<leader>c", group = "Code" },
      { "<leader>b", group = "Buffers" },
      { "<leader>w", group = "Windows" },
      -- { "<leader>s", group = "Разделение (Splits)" },
      -- { "<leader>x", group = "Ошибки / Диагностика" },
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Local binds for buffer (Which-Key)",
    },
  },
}

