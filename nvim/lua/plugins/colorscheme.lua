-- Install the theme
vim.pack.add({
  {src = 'https://github.com/Mofiqul/adwaita.nvim'},
  {src = 'https://github.com/Mofiqul/vscode.nvim'},
  {src = "https://github.com/catppuccin/nvim", name = "catppuccin"},
})

-- Load it

local vscode_status, _ = pcall(require, "vscode")
local adwaita_status, _ = pcall(require, "adwaita")
local catppuccin_status, cattpuccin = pcall(require, "catppuccin")

if catppuccin_status then
  cattpuccin.setup({
    flavour = 'mocha', -- 'latte', 'frappe', 'macchiato', 'mocha'
    no_italic = true,
  })
  vim.cmd('colorscheme catppuccin-nvim')
elseif vscode_status then
  vim.cmd('colorscheme vscode')
elseif adwaita_status then
  vim.g.adwaita_darker = true
  vim.cmd('colorscheme adwaita')
else
  vim.cmd('colorscheme catppuccin')
end
