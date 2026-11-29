return {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
        "catppuccin",
    },
    event = "VeryLazy",
    keys = {
        -- Quick buffer switching
        { "<S-h>",      "<cmd>BufferLineCyclePrev<cr>", desc = "Previous buffer" },
        { "<S-l>",      "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
        { "[b",         "<cmd>BufferLineCyclePrev<cr>", desc = "Previous buffer" },
        { "]b",         "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },

        -- Move buffer position in the tabline
        { "<leader>bh", "<cmd>BufferLineMovePrev<cr>",  desc = "Move buffer left" },
        { "<leader>bl", "<cmd>BufferLineMoveNext<cr>",  desc = "Move buffer right" },

        -- Close & manage buffers without closing the window/Neovim
        {
            "<leader>bd",
            function()
                Snacks.bufdelete()
            end,
            desc = "Delete current buffer",
        },
        { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers" },
        { "<leader>br", "<cmd>BufferLineCloseRight<cr>",  desc = "Close buffers to the right" },
        { "<leader>bL", "<cmd>BufferLineCloseLeft<cr>",   desc = "Close buffers to the left" },
        { "<leader>bp", "<cmd>BufferLineTogglePin<cr>",   desc = "Pin/unpin buffer" },
        { "<leader>bs", "<cmd>BufferLinePick<cr>",        desc = "Pick buffer by letter" },
    },
    opts = function()
        local catppuccin_highlights = {}
        local ok, catppuccin_bufferline = pcall(require, "catppuccin.groups.integrations.bufferline")
        if ok then
            catppuccin_highlights = catppuccin_bufferline.get()
        end

        return {
            highlights = catppuccin_highlights,
            options = {
                mode = "buffers",
                themable = true,
                numbers = "none",
                close_command = function(n)
                    Snacks.bufdelete(n)
                end,
                right_mouse_command = function(n)
                    Snacks.bufdelete(n)
                end,
                left_mouse_command = "buffer %d",
                indicator = {
                    style = "icon",
                    icon = "▎",
                },
                buffer_close_icon = "  ",
                modified_icon = "●",
                close_icon = "",
                left_trunc_marker = "",
                right_trunc_marker = "",
                diagnostics = "nvim_lsp", -- Show LSP error/warning icons on buffer tabs
                always_show_bufferline = true,
                separator_style = "thin",
                -- Push bufferline to the right when neo-tree is open
                offsets = {
                    {
                        filetype = "neo-tree",
                        text = "File Explorer",
                        highlight = "Directory",
                        text_align = "left",
                        separator = true,
                    },
                },
            },
        }
    end,
}
