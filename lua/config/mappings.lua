local function map(m, k, v)
    vim.keymap.set(m, k, v, { noremap = true, silent = true })
end

map("", "<Space>", "<Nop>")
map("i", "jj", "<Esc>")
map("i", "оо", "<Esc>") -- Russian release
map("s", "jj", "<Esc>")
-- map("n", "q:", "<Nop>")
-- Disable command-line window (q: / :q typo protection) regardless of typing speed
vim.keymap.set("n", "q:", "<Nop>", { desc = "Disable command-line window" })
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- windows - ctrl nav, fn resize
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")
map("n", "<leader>uw", ":set wrap!<CR>")        --toggle wrap
map('n', '<leader>vs', ':vsplit<CR>:bnext<CR>') --ver split + open next buffer
map("n", "<C-s>", ":w<CR>")                     --write but one less key

map("n", "J", "mzJ`z")
-- map("n", "<C-d>", "<C-d>zz")
-- map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")
map("n", "=ap", "ma=ap'a")
-- vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
-- vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- greatest remap ever
vim.keymap.set("x", "<leader>p", [["_dP]])

-- next greatest remap ever : asbjornHaland
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])

vim.keymap.set({ "n", "v" }, "<leader>d", "\"_d")

-- vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
