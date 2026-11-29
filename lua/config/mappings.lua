local function map(m, k, v)
    vim.keymap.set(m, k, v, { noremap = true, silent = true })
end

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
map("n", "<leader>uw", ":set wrap!<CR>")        --toggle wrap
map('n', '<leader>vs', ':vsplit<CR>:bnext<CR>') --ver split + open next buffer
map("n", "<C-s>", ":w<CR>")                     --write but one less key
