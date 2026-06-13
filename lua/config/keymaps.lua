-- copying
vim.keymap.set("n", "<leader>yp", function()
  local path = vim.fn.expand("%:.")
  vim.fn.setreg("+", path)
  vim.notify("Copied: " .. path)
end, { desc = "Yank path" })

vim.keymap.set("n", "<leader>ypn", function()
  local path = vim.fn.expand("%:.") .. ":" .. vim.fn.line(".")
  vim.fn.setreg("+", path)
  vim.notify("Copied: " .. path)
end, { desc = "Yank path with line number" })

vim.keymap.set("n", "<leader>ytp", function()
  local path = "bin/rails test " .. vim.fn.expand("%:.")
  vim.fn.setreg("+", path)
  vim.notify("Copied: " .. path)
end, { desc = "Yank test path" })

vim.keymap.set("n", "<leader>ytpn", function()
  local path = "bin/rails test " .. vim.fn.expand("%:.") .. ":" .. vim.fn.line(".")
  vim.fn.setreg("+", path)
  vim.notify("Copied: " .. path)
end, { desc = "Yank test path with line number" })

vim.keymap.set("n", "<leader>wh", "<C-w>h", { desc = "Focus left window" })
vim.keymap.set("n", "<leader>wl", "<C-w>l", { desc = "Focus right window" })
vim.keymap.set("n", "<leader>wj", "<C-w>j", { desc = "Focus down window" })
vim.keymap.set("n", "<leader>wk", "<C-w>k", { desc = "Focus up window" })

vim.keymap.set("n", "<leader>we", function()
  Snacks.picker.explorer()
end, { desc = "Focus explorer" })
