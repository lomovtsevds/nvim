return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        explorer = { enabled = false },
        picker = { enabled = false },
        lazygit = { enabled = true },

        bigfile = { enabled = true },
        indent = { enabled = true },
        input = { enabled = true },
        notifier = {
            enabled = true,
            timeout = 3000,
        },
        scroll = {
            enabled = true,
            filter = function(buf)
                return vim.g.snacks_scroll ~= false
                    and vim.b[buf].snacks_scroll ~= false
                    and vim.bo[buf].buftype ~= "terminal"
                    and vim.bo[buf].filetype ~= "markdown"
            end,
        },
        words = { enabled = true },
        terminal = {
            enabled = true,
            win = {
                position = "float", -- Options: "float", "bottom", "right"
                border = "rounded",
                width = 0.85,
                height = 0.80,
                wo = {
                    winblend = 0,
                },
            },
        },
    },
    keys = {
        -- Toggle floating terminal (Ctrl + / works in both Normal and Terminal modes)
        {
            "<c-/>",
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

        -- Notifications & Words keys from before
        {
            "<leader>un",
            function()
                Snacks.notifier.hide()
            end,
            desc = "Dismiss all notifications",
        },
        -- Notifications & Words keys from before
        {
            "<leader>gg",
            function()
                Snacks.lazygit()
            end,
            desc = "Open LazyGit",
        },
        {
            "<leader>nh",
            function()
                Snacks.notifier.show_history()
            end,
            desc = "Notification history",
        },
    },
}
