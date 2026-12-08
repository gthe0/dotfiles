-- Leader key
vim.g.mapleader = " "
vim.g.localleader = "\\"

-- Move region up/down and autoformat
vim.keymap.set("v", "<M-j>", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "<M-k>", ":m '<-2<CR>gv=gv")

-- Move line up/down in Normal Mode (VS Code style)
vim.keymap.set("n", "<M-j>", ":m .+1<CR>==", { desc = "Move line down" })
vim.keymap.set("n", "<M-k>", ":m .-2<CR>==", { desc = "Move line up" })

-- Do not overwrite default register with killed text
vim.keymap.set("x", "<leader>p", [["_dP]])

-- Yank to clipboard
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])

-- Go to prev/next diagnostics and open a float
vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "previous diagnostics" })
vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count =  1, float = true }) end, { desc = "next diagnostics" })

-- One shortcut
vim.keymap.set({"n","v","i"}, "<S-F8>", function() vim.diagnostic.jump({ count = -1, float = true }) end, { desc = "previous diagnostics" })
vim.keymap.set({"n","v","i"}, "<F8>",   function() vim.diagnostic.jump({ count =  1, float = true }) end, { desc = "next diagnostics" })

-- Window management
vim.keymap.set({"n", "v"}, "<leader>w", "<C-w>", { desc = "Easier to open Window Mode"})

-- Toggle diagnostics on or off
vim.keymap.set("n", "<leader>td", function()
  local enabled = not vim.diagnostic.is_enabled()
  vim.diagnostic.enable(enabled)
  vim.notify("Diagnostics " .. (enabled and "enabled" or "disabled"), vim.log.levels.INFO)
end, { desc = "Toggle diagnostics globally" })

-- I am not sure if the following are a good idea at all
vim.keymap.set("i", "<C-f>", "<Right>",     { desc = "Go forwards a character"})
vim.keymap.set("i", "<M-f>", "<C-Right>", { desc = "Go forwards a word"})

vim.keymap.set("i", "<C-b>", "<Left>",     { desc = "Go backwards a character"})
vim.keymap.set("i", "<M-b>", "<C-Left>", { desc = "Go backwards a word"})

vim.keymap.set("i", "<C-d>", "<Del>", { desc = "Delete character"})

vim.keymap.set("i", "<C-a>", "<Home>",  { desc = "Go to Start of line"})
vim.keymap.set("i", "<C-e>", "<End>",   { desc = "Go to End of line"})

