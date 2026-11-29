-- vim.opt.timeout = true
-- vim.opt.timeoutlen = 300 -- Time in ms to wait for a mapped sequence (makes which-key pop up fast)

vim.o.number = true
vim.o.relativenumber = true
-- vim.o.number = true
-- vim.o.relativenumber = true
vim.o.numberwidth = 4
vim.o.smarttab = true
vim.o.cindent = true
-- vim.o.tabstop = 4

vim.opt.expandtab = true -- Превращать нажатие Tab в пробелы
-- vim.opt.tabstop = indent      -- Сколько пробелов визуально занимает символ \t в файле
-- vim.opt.softtabstop = indent  -- Сколько пробелов вставляется/удаляется при нажатии Tab и Backspace
-- vim.opt.shiftwidth = indent   -- Размер отступа при автовыравнивании (>> , << , ==)
vim.opt.tabstop = 4        -- Сколько пробелов видит редактор для одного таба (визуально)
vim.opt.shiftwidth = 4     -- Сколько пробелов добавляет команда >> / <<
vim.opt.softtabstop = 4    -- Сколько пробелов добавляет/удаляет Tab при редактировании

vim.opt.smartindent = true -- Умные автоматические отступы при переносе строки
vim.opt.autoindent = true  -- Сохранять отступ текущей строки на новой

-- Hide default mode indicator (e.g. -- INSERT --) since lualine already shows it
vim.opt.showmode = false
-- Hide command line when not in use so lualine sits flush at the very bottom
vim.opt.cmdheight = 0
-- Ensure a single global statusline at the bottom
vim.opt.laststatus = 3

-- vim.opt.colorcolumn = 81
vim.opt.spell = false
vim.opt.spelllang = ''
vim.opt.shortmess:append("W") -- no "written" message
vim.opt.shortmess:append("F")

vim.o.clipboard = "unnamedplus" --system clipboard integration

vim.o.backup = false
vim.o.undofile = true   --undos are saved to file
vim.o.cursorline = true --highlight line
-- vim.o.ttyfast = true --faster scrolling
vim.o.wrap = false
-- Always keep the signcolumn open so text never shifts horizontally
vim.opt.signcolumn = "yes"
vim.o.conceallevel = 2
vim.o.concealcursor = "nc"
-- vim.o.foldmethod = "expr"

-- Faster CursorHold updates (prevents 4-second periodic stutter spikes)
-- vim.opt.updatetime = 4000

-- Disable heavy UI features inside terminal buffers
vim.api.nvim_create_autocmd("TermOpen", {
    callback = function()
        vim.opt_local.number = false
        vim.opt_local.relativenumber = false
        vim.opt_local.signcolumn = "no"
        vim.b.snacks_scroll = false
        vim.b.snacks_indent = false
    end,
})
