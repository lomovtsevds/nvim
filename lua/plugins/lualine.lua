local cached_layout = ''

-- 1. Функция разбора строки от Sway
local function parse_layout(data)
    if not data or data == '' then return end
    -- Ищем активную раскладку в пришедшем JSON
    local layout = data:match('"xkb_active_layout_name"%s*:%s*"([^"]+)"')
    if layout then
        local new_val = layout:match('Russian') and '-- RUSSIAN --' or ''
        if new_val ~= cached_layout then
            cached_layout = new_val
            vim.schedule(function()
                require('lualine').refresh()
            end)
        end
    end
end

-- 2. Первичная проверка при старте Neovim (чтобы узнать раскладку сразу при запуске)
vim.system({ 'swaymsg', '-t', 'get_inputs' }, { text = true }, function(obj)
    if obj.code == 0 then
        parse_layout(obj.stdout)
    end
end)

-- 3. Долгоживущая подписка на события ввода Sway (-m означает monitor / слушать бесконечно)
local sub_proc = vim.system({ 'swaymsg', '-t', 'subscribe', '-m', '["input"]' }, {
    text = true,
    stdout = function(_, data)
        parse_layout(data)
    end,
})

-- 4. Аккуратно убиваем фоновый процесс при закрытии Neovim
vim.api.nvim_create_autocmd('VimLeavePre', {
    callback = function()
        if sub_proc then
            sub_proc:kill(15) -- SIGTERM
        end
    end,
})

return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    opts = {
        options = {
            theme = "auto",
            globalstatus = true, -- Single unified statusline across all splits
            component_separators = { left = "", right = "" },
            section_separators = { left = "", right = "◢" }, -- 

            disabled_filetypes = {
                statusline = {
                    -- "neo-tree",
                    "lazy" },
            },
        },
        sections = {
            lualine_a = {
                {
                    "mode",
                    fmt = function(str)
                        return "-- " .. str .. " --"
                    end,
                    separator = { right = "" },
                },
                {
                    function()
                        return cached_layout
                    end,
                    -- Компонент полностью скрывается, когда раскладка не русская:
                    cond = function()
                        return cached_layout ~= ""
                    end,
                    color = { fg = "#ffffff", bg = "#d75f5f", gui = "bold" },
                    separator = { right = "" },
                },
            },
            lualine_b = {
                {
                    "branch",
                    icon = "",
                },
                {
                    "diff",
                    -- symbols = { added = " ", modified = " ", removed = " " },
                    symbols = { added = "+", modified = "!", removed = "-" },
                },
            },
            lualine_c = {
                {
                    "filename",
                    path = 1, -- 0 = filename only, 1 = relative path, 2 = absolute path
                    symbols = {
                        modified = " ●",
                        readonly = " ",
                        unnamed = "[No Name]",
                    },
                },
            },
            lualine_x = {
                {
                    "diagnostics",
                    -- sections = { "error", "warn" },
                    update_in_insert = false,
                    symbols = { error = " ", warn = " ", info = " ", hint = " " },
                },
                "encoding",
                "filetype",
            },
            lualine_y = { "progress" },
            lualine_z = { "location" },
        },
    },
}
