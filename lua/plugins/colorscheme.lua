return {
    -- 1. Catppuccin (active default theme)
    {
        "catppuccin/nvim",
        name = "catppuccin",
        lazy = false,
        priority = 1000,
        keys = {
            { "<leader>uc", "<cmd>FzfLua colorschemes<cr>", desc = "Switch colorscheme" },
        },
        opts = {
            flavour = "mocha",
            -- flavour = "latte",
            transparent_background = true,
            term_colors = true,
            float = {
                transparent = true,
                solid = false,
            },
            styles = {
                comments = { "italic" },
                conditionals = { "italic" },
            },
            default_integrations = true,
            auto_integrations = true,
        },
        config = function(_, opts)
            require("catppuccin").setup(opts)
            vim.cmd.colorscheme("catppuccin")
        end,
    },

    -- 2. TokyoNight (lazy-loaded on demand)
    {
        "folke/tokyonight.nvim",
        lazy = true,
        opts = {
            style = "moon", -- Options: "storm", "moon", "night", "day"
            transparent = true,
            terminal_colors = true,
            styles = {
                comments = { italic = true },
                keywords = { italic = true },
                sidebars = "transparent",
                floats = "transparent",
            },
        },
    },

    -- 3. Gruvbox (lazy-loaded on demand)
    {
        "ellisonleao/gruvbox.nvim",
        lazy = true,
        opts = {
            terminal_colors = true,
            undercurl = true,
            underline = true,
            bold = true,
            italic = {
                strings = true,
                emphasis = true,
                comments = true,
                operators = false,
                folds = true,
            },
            contrast = "", -- Options: "hard", "soft", or "" (medium)
            transparent_mode = true,
        },
    },

    -- 4. Rose Pine (lazy-loaded on demand, configured for Moon variant)
    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = true,
        opts = {
            variant = "moon", -- Options: "auto", "main", "moon", "dawn"
            dark_variant = "moon",
            styles = {
                bold = true,
                italic = true,
                transparency = true,
            },
        },
    },
}
