return {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
        check_ts = true,  -- Use Treesitter to avoid pairing inside strings/comments
        ts_config = {
            lua = { "string" }, -- Don't add pairs in lua string treesitter nodes
            javascript = { "template_string" },
        },
        fast_wrap = {
            map = "<M-e>", -- Press Alt+e in Insert mode to quickly wrap text in brackets
            chars = { "{", "[", "(", '"', "'" },
            pattern = [=[[%'%"%>%]%)%}%,]]=],
            end_key = "$",
            before_key = "h",
            after_key = "l",
            cursor_pos_before = true,
            keys = "qwertyuiopzxcvbnmasdfghjkl",
            manual_position = true,
            highlight = "Search",
            highlight_grey = "Comment",
        },
    },
}
