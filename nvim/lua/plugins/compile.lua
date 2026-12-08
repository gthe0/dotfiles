vim.pack.add({
  {
    src = 'https://github.com/ej-shafran/compile-mode.nvim',
    version = vim.version.range("^5.0.0")
  }
})

vim.g.compile_mode = {
  default_command = "",

}

local map = vim.keymap.set

map("n", "<leader>pc", "<cmd>Compile<CR>", { desc = "Compile command" })
map("n", "<leader>pr", "<cmd>Compile<CR>", { desc = "Compile command" })

map({"n", "v", "i"}, "<C-x><C-x>", "<cmd>Compile<CR>", { desc = "Compile command" })
map({"n", "v", "i"}, "<C-x><C-r>", "<cmd>Recompile<CR>", { desc = "Recompile last command" })

-- Jump through error list
map("n", "]e", "<cmd>NextError<CR>", { desc = "Next compilation error" })
map("n", "[e", "<cmd>PrevError<CR>", { desc = "Previous compilation error" })
