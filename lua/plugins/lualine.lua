local cached_layout = ''
local is_wayland = os.getenv('WAYLAND_DISPLAY') ~= nil

-- Общая функция обновления статуса в lualine
local function set_layout_state(is_ru)
    local new_val = is_ru and '-- RUSSIAN --' or ''
    if new_val ~= cached_layout then
        cached_layout = new_val
        vim.schedule(function()
            require('lualine').refresh()
        end)
    end
end

local sub_proc = nil

if is_wayland then
    -- ==================== ДРАЙВЕР ДЛЯ SWAY (Wayland) ====================
    local function parse_sway(data)
        if not data or data == '' then return end
        local layout = data:match('"xkb_active_layout_name"%s*:%s*"([^"]+)"')
        if layout then
            set_layout_state(layout:match('Russian') ~= nil)
        end
    end

    vim.system({ 'swaymsg', '-t', 'get_inputs' }, { text = true }, function(obj)
        if obj.code == 0 then parse_sway(obj.stdout) end
    end)

    sub_proc = vim.system({ 'swaymsg', '-t', 'subscribe', '-m', '["input"]' }, {
        text = true,
        stdout = function(_, data) parse_sway(data) end,
    })

    vim.api.nvim_create_autocmd('InsertLeave', {
        callback = function()
            if cached_layout ~= '' then
                vim.system({ 'swaymsg', 'input', 'type:keyboard', 'xkb_switch_layout', '0' })
            end
        end,
    })
else
    -- ==================== ДРАЙВЕР ДЛЯ i3wm (X11) ====================
    local function parse_x11(data)
        if not data or data == '' then return end
        -- Берем последнюю непустую строку, если пришло сразу несколько событий
        local last_line = data:match('([^\r\n]+)[\r\n]*$')
        if last_line then
            set_layout_state(last_line:match('^ru') ~= nil)
        end
    end

    -- 1. Первичная проверка при старте
    vim.system({ 'xkb-switch' }, { text = true }, function(obj)
        if obj.code == 0 then parse_x11(obj.stdout) end
    end)

    -- 2. Мгновенная подписка на смену раскладки в X11 (-W = wait/watch)
    sub_proc = vim.system({ 'xkb-switch', '-W' }, {
        text = true,
        stdout = function(_, data) parse_x11(data) end,
    })

    -- 3. Возврат на английский при выходе в Normal mode
    vim.api.nvim_create_autocmd('InsertLeave', {
        callback = function()
            if cached_layout ~= '' then
                vim.system({ 'xkb-switch', '-s', 'us' })
            end
        end,
    })
end

-- Корректно завершаем фоновый процесс при выходе из Neovim
vim.api.nvim_create_autocmd('VimLeavePre', {
    callback = function()
        if sub_proc then
            sub_proc:kill(15)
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
