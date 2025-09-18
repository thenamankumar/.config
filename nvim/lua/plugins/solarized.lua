return {
  "shaunsingh/solarized.nvim",
  priority = 1000,
  config = function()
    -- Configuration options
    vim.g.solarized_italic_comments = true
    vim.g.solarized_italic_keywords = true
    vim.g.solarized_italic_functions = true
    vim.g.solarized_italic_variables = false
    vim.g.solarized_contrast = true
    vim.g.solarized_borders = false
    vim.g.solarized_disable_background = false

    -- Load the colorscheme
    require('solarized').set()
  end,
}
