return {
    "kdheepak/lazygit.nvim",
    lazy = true,
    theme = "auto",
    cmd = {
        "LazyGit",
        "LazyGitConfig",
        "LazyGitCurrentFile",
        "LazyGitFilter",
        "LazyGitFilterCurrentFile",
    },
    dependencies = {
        "nvim-lua/plenary.nvim",
    },
    keys = {
        { "<leader>gg", "<cmd>LazyGit<cr>",            desc = "Open LazyGit" },
        { "<leader>gf", "<cmd>LazyGitCurrentFile<cr>", desc = "Open LazyGit (current file)" },
    },
    config = function()
        -- Floating window scaling (0.9 = 90% of editor width/height)
        vim.g.lazygit_floating_window_scaling_factor = 0.9
        -- Rounded border characters
        vim.g.lazygit_floating_window_border_chars = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" }
        -- Use plenary.nvim to manage floating window
        vim.g.lazygit_floating_window_use_plenary = 1
    end,
}
