-- vim.opt.timeout = true
-- vim.opt.timeoutlen = 300 -- Time in ms to wait for a mapped sequence (makes which-key pop up fast)

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.numberwidth = 4
vim.opt.smarttab = true
vim.opt.cindent = true

vim.opt.expandtab = true   -- Превращать нажатие Tab в пробелы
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

-- vim.opt.clipboard = "unnamedplus" --system clipboard integration

vim.opt.backup = false
vim.opt.undofile = true   --undos are saved to file
vim.opt.cursorline = true --highlight line
-- vim.opt.ttyfast = true --faster scrolling
vim.opt.wrap = false
-- Always keep the signcolumn open so text never shifts horizontally
vim.opt.signcolumn = "yes"
vim.opt.conceallevel = 2
vim.opt.concealcursor = "nc"
-- vim.o.foldmethod = "expr"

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
