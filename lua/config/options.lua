local function map(m, k, v)
  vim.keymap.set(m, k, v, { noremap = true, silent = true })
end

vim.o.number = true
vim.o.relativenumber = true

map("", "<Space>", "<Nop>")
map("n", "q:", "<Nop>")
map("i", "jj", "<Esc>")
map("s", "jj", "<Esc>")
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
-- map("n", "<Leader>pv", vim.cmd.Ex)
-- map("n", "<Leader>e", "<cmd>Neotree toggle<CR>")

-- windows - ctrl nav, fn resize
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")
map("n", "<leader>uw", ":set wrap!<CR>") --toggle wrap
map('n', '<leader>vs', ':vsplit<CR>:bnext<CR>') --ver split + open next buffer
map("n", "<C-s>", ":w<CR>") --write but one less key
-- 

-- vim.opt.timeout = true
-- vim.opt.timeoutlen = 300 -- Time in ms to wait for a mapped sequence (makes which-key pop up fast)


-- vim.o.number = true
-- vim.o.relativenumber = true
vim.o.numberwidth = 4
vim.o.smarttab = true
vim.o.cindent = true
-- vim.o.tabstop = 4

vim.opt.expandtab = true      -- Превращать нажатие Tab в пробелы
-- vim.opt.tabstop = indent      -- Сколько пробелов визуально занимает символ \t в файле
-- vim.opt.softtabstop = indent  -- Сколько пробелов вставляется/удаляется при нажатии Tab и Backspace
-- vim.opt.shiftwidth = indent   -- Размер отступа при автовыравнивании (>> , << , ==)
vim.opt.tabstop = 4      -- Сколько пробелов видит редактор для одного таба (визуально)
vim.opt.shiftwidth = 4   -- Сколько пробелов добавляет команда >> / <<
vim.opt.softtabstop = 4  -- Сколько пробелов добавляет/удаляет Tab при редактировании

vim.opt.smartindent = true    -- Умные автоматические отступы при переносе строки
vim.opt.autoindent = true     -- Сохранять отступ текущей строки на новой

-- -- Hide default mode indicator (e.g. -- INSERT --) since lualine already shows it
-- vim.opt.showmode = false
-- -- Hide command line when not in use so lualine sits flush at the very bottom
-- vim.opt.cmdheight = 0
-- -- Ensure a single global statusline at the bottom
-- vim.opt.laststatus = 3

-- vim.opt.colorcolumn = 81
vim.opt.spell = false
vim.opt.spelllang = ''
vim.opt.shortmess:append("W") -- no "written" message
vim.opt.shortmess:append("F")

vim.o.clipboard = "unnamedplus" --system clipboard integration

vim.o.backup = false
vim.o.undofile = true --undos are saved to file
vim.o.cursorline = true --highlight line
vim.o.ttyfast = true --faster scrolling
