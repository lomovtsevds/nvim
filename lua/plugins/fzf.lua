return {
    "ibhagwan/fzf-lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    cmd = "FzfLua",
    -- Intercept vim.ui.select immediately on startup so menus (like Neo-tree Y) use fzf-lua
    init = function()
        ---@diagnostic disable-next-line: duplicate-set-field
        vim.ui.select = function(...)
            require("lazy").load({ plugins = { "fzf-lua" } })
            require("fzf-lua").register_ui_select({
                winopts = {
                    height = 0.35,
                    width = 0.50,
                    border = "rounded",
                },
            })
            return vim.ui.select(...)
        end
    end,
    keys = {
        { "<leader>ff",    "<cmd>FzfLua files<cr>",                 desc = "Find files" },
        { "<leader>fw",    "<cmd>FzfLua live_grep<cr>",             desc = "Live grep" },
        { "<leader>fb",    "<cmd>FzfLua buffers<cr>",               desc = "Find buffers" },
        { "<leader>fr",    "<cmd>FzfLua oldfiles<cr>",              desc = "Recent files" },
        { "<leader>fc",    "<cmd>FzfLua grep_cword<cr>",            desc = "Find word under cursor" },
        { "<leader>fh",    "<cmd>FzfLua help_tags<cr>",             desc = "Help tags" },
        { "<leader>fk",    "<cmd>FzfLua keymaps<cr>",               desc = "Keymaps" },
        { "<leader>f<cr>", "<cmd>FzfLua resume<cr>",                desc = "last search" },
        { "<leader>/",     "<cmd>FzfLua lgrep_curbuf<cr>",          desc = "Grep in current buffer" },

        { "<leader>fs",    "<cmd>FzfLua lsp_document_symbols<cr>",  desc = "Find symbols (functions/classes)" },
        { "<leader>fS",    "<cmd>FzfLua lsp_workspace_symbols<cr>", desc = "Find workspace symbols" },
        { "<leader>gS",    "<cmd>FzfLua git_status<cr>",            desc = "Git status (fzf)" },
        { "<leader>gc",    "<cmd>FzfLua git_bcommits<cr>",          desc = "Git buffer commits" },
        { "<leader>fu",    "<cmd>FzfLua undotree<cr>",              desc = "Undo history" },
    },
    opts = {
        "default-title",
        winopts = {
            height = 0.85,
            width = 0.80,
            border = "rounded",
            preview = {
                layout = "flex",
                flip_columns = 120,
            },
        },
        files = {
            fd_opts = [[--color=never --type f --hidden --follow --exclude .git]],
        },
        grep = {
            rg_opts = [[--column --line-number --no-heading --color=always --smart-case --max-columns=4096 -e]],
        },
    },
    config = function(_, opts)
        local fzf = require("fzf-lua")
        fzf.setup(opts)
        fzf.register_ui_select({
            winopts = {
                height = 0.35,
                width = 0.50,
                border = "rounded",
            },
        })
    end,
}
