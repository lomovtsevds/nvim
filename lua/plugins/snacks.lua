return {
  "folke/snacks.nvim",
  priority = 1000,
  lazy = false,
  opts = {
    explorer = { enabled = false },
    picker = { enabled = false },
    lazygit = { enabled = false },

    bigfile = { enabled = true },
    indent = { enabled = true },
    input = { enabled = true },
    notifier = {
      enabled = true,
      timeout = 3000,
    },
    scroll = { enabled = true },
    words = { enabled = true },
    terminal = {
      enabled = true,
      win = {
        position = "float", -- Options: "float", "bottom", "right"
        border = "rounded",
        width = 0.85,
        height = 0.80,
      },
    },
  },
  keys = {
    -- Toggle floating terminal (Ctrl + / works in both Normal and Terminal modes)
    {
      -- "<c-/>",
      "<leader>tt",
      function()
        Snacks.terminal(nil, { 
              win = {
                position = "float", -- Options: "float", "bottom", "right"
                border = "rounded",
                width = 0.85,
                height = 0.80,
              },
         })
      end,
      desc = "Toggle floating terminal",
      mode = { "n", "t" },
    },
    -- Alternative keybind for terminals where Ctrl+/ sends Ctrl+_
    -- {
    --   "<c-_>",
    --   function()
    --     Snacks.terminal()
    --   end,
    --   desc = "which_key_ignore",
    --   mode = { "n", "t" },
    -- },
    -- Toggle bottom split terminal
    {
      "<leader>tb",
      function()
        Snacks.terminal(nil, { win = { position = "bottom", height = 0.3 } })
      end,
      desc = "Toggle bottom terminal",
    },

    -- Notifications & Words keys from before
    {
      "<leader>un",
      function()
        Snacks.notifier.hide()
      end,
      desc = "Dismiss all notifications",
    },
    {
      "<leader>nh",
      function()
        Snacks.notifier.show_history()
      end,
      desc = "Notification history",
    },
    {
      "]]",
      function()
        Snacks.words.jump(vim.v.count1)
      end,
      desc = "Next reference",
      mode = { "n", "t" },
    },
    {
      "[[",
      function()
        Snacks.words.jump(-vim.v.count1)
      end,
      desc = "Previous reference",
      mode = { "n", "t" },
    },
  },
}

