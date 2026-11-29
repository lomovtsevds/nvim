
-- disable automatic comment on newline
vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
    vim.opt_local.formatoptions:remove({ "c", "r", "o" })
    end,
})

-- highlight text on yank
vim.api.nvim_create_autocmd("TextYankPost", {
    pattern = "*",
    callback = function()
    vim.highlight.on_yank({ timeout = 200 })
    end,
})

-- restore cursor pos on file open
vim.api.nvim_create_autocmd("BufReadPost", {
	pattern = "*",
	callback = function()
	local line = vim.fn.line("'\"")
	if line > 1 and line <= vim.fn.line("$") then
		vim.cmd("normal! g'\"")
	end
end,
})

vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    local startuptime = vim.fn.reltimefloat(vim.fn.reltime(vim.g.start_time))
    vim.g.startup_time_ms = string.format("%.2f ms", startuptime * 1000)
  end,
})

-- Автоматический возврат на английскую раскладку (индекс 0) при выходе в Normal mode
vim.api.nvim_create_autocmd('InsertLeave', {
  callback = function()
    -- Проверяем cached_layout, чтобы не дёргать swaymsg впустую, если и так включен английский
    if cached_layout ~= '' then
      vim.system({ 'swaymsg', 'input', 'type:keyboard', 'xkb_switch_layout', '0' })
    end
  end,
})

-- -- Аккуратно убиваем фоновый процесс при закрытии Neovim
-- vim.api.nvim_create_autocmd('VimLeavePre', {
--   callback = function()
--     if sub_proc then
--       sub_proc:kill(15) -- SIGTERM
--     end
--   end,
-- })
--
