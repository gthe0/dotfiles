local active_theme = "vscode"

-- Install external themes
vim.pack.add({
  { src = "https://github.com/savq/melange-nvim" },
  { src = "https://github.com/sainnhe/everforest" },
  { src = "https://github.com/Mofiqul/vscode.nvim" },
  { src = "https://github.com/sainnhe/gruvbox-material" },
  { src = "https://github.com/alexpasmantier/hubbamax.nvim" },
})

-- Per-theme configuration & loader functions
local theme_loaders = {
  ["aurum-night"] = function()
    return pcall(vim.cmd.colorscheme, "aurum-night")
  end,

  ["gruvbox-material"] = function()
    vim.g.gruvbox_material_background = "medium" -- "hard", "medium", or "soft"
    vim.g.gruvbox_material_foreground = "material" -- "material", "mix", or "original"
    vim.g.gruvbox_material_enable_italic = 0
    vim.g.gruvbox_material_disable_italic_comment = 1
    return pcall(vim.cmd.colorscheme, "gruvbox-material")
  end,

  ["everforest"] = function()
    vim.g.everforest_background = "medium" -- "hard", "medium", or "soft"
    vim.g.everforest_enable_italic = 0
    vim.g.everforest_disable_italic_comment = 1
    return pcall(vim.cmd.colorscheme, "everforest")
  end,

  ["melange"] = function()
    return pcall(vim.cmd.colorscheme, "melange")
  end,

  ["hubbamax"] = function()
    return pcall(vim.cmd.colorscheme, "hubbamax")
  end,

  ["vscode"] = function()
    local ok, vscode = pcall(require, "vscode")
    if not ok then
      return false
    end
    vscode.setup({ style = "dark"})
    return pcall(vim.cmd.colorscheme, "vscode")
  end,

  ["retrobox"] = function()
    return pcall(vim.cmd.colorscheme, "retrobox")
  end,
}

-- Apply chosen theme with automatic fallback to built-in retrobox
vim.o.background = "dark"
local loader = theme_loaders[active_theme]
local loaded = loader and loader() or pcall(vim.cmd.colorscheme, active_theme)

if not loaded then
  vim.notify("Failed to load theme '" .. active_theme .. "', falling back to retrobox", vim.log.levels.WARN)
  vim.cmd.colorscheme("retrobox")
end
