return {
    -- 1. Auto-install formatters via Mason
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = { "williamboman/mason.nvim" },
        event = "VeryLazy",
        opts = {
            ensure_installed = {
                "clang-format", -- C / C++
                "ruff",         -- Python (formatter + import sorter)
                "stylua",       -- Lua
                "shfmt",        -- Bash / Shell formatter
                "shellcheck",   -- Bash / Shell linter (используется внутри bashls)
                "cmakelang",    -- CMake formatter (cmake-format)
            },
            auto_update = false,
            run_on_start = true,
        },
    },

    -- 2. Main formatter plugin
    {
        "stevearc/conform.nvim",
        event = { "BufWritePre" },
        cmd = { "ConformInfo" },
        keys = {
            {
                "<leader>cf",
                function()
                    require("conform").format({ async = true, lsp_format = "fallback" })
                end,
                mode = { "n", "v" },
                desc = "Format buffer or selection",
            },
            {
                "<leader>uf",
                function()
                    vim.g.disable_autoformat = not vim.g.disable_autoformat
                    vim.notify("Autoformat (global): " .. (vim.g.disable_autoformat and "OFF" or "ON"))
                end,
                desc = "Toggle autoformat (global)",
            },
            {
                "<leader>uF",
                function()
                    vim.b.disable_autoformat = not vim.b.disable_autoformat
                    vim.notify("Autoformat (buffer): " .. (vim.b.disable_autoformat and "OFF" or "ON"))
                end,
                desc = "Toggle autoformat (buffer)",
            },
        },
        opts = {
            formatters_by_ft = {
                c = { "clang-format" },
                cpp = { "clang-format" },
                python = { "ruff_organize_imports", "ruff_format" },
                lua = { "stylua" },
                gdscript = { "gdformat" },
                sh = { "shfmt" },
                bash = { "shfmt" },
                cmake = { "cmake_format" },
                javascript = { "prettier" },
                typescript = { "prettier" },
                json = { "prettier" },
            },

            -- Format automatically on save unless disabled globally or per-buffer
            format_on_save = function(bufnr)
                if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
                    return
                end
                return {
                    timeout_ms = 500,
                    lsp_format = "fallback",
                }
            end,
        },
    },
}
