return {
  "MeanderingProgrammer/render-markdown.nvim",
  ft = { "markdown" }, -- Lazy-load only when opening markdown files
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
  },
  keys = {
    { "<leader>um", "<cmd>RenderMarkdown toggle<cr>", desc = "Toggle Markdown rendering" },
  },
  opts = {
    -- -- Render faster after jumps (default debounce is 100ms)
    -- debounce = 10,
    -- max_file_size = 10.0, -- MB
    --
    -- -- Render in Normal, Command, and Terminal/Visual modes smoothly
    -- render_modes = { "n", "c", "t" },
    --
    -- -- ... все твои настройки link, callout, checkbox, bullet, quote, anti_conceal без изменений
  },
  -- config = function(_, opts)
  --   require("render-markdown").setup(opts)
  --
  --   -- Force re-render after scrolling or jumping (e.g. G, gg, Ctrl-d)
  --   vim.api.nvim_create_autocmd({ "WinScrolled", "CursorHold" }, {
  --     pattern = "*.md",
  --     callback = function()
  --       vim.schedule(function()
  --         pcall(vim.cmd, "RenderMarkdown render")
  --       end)
  --     end,
  --   })
  -- end,
}

