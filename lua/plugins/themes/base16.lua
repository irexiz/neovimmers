return {
  'ellisonleao/gruvbox.nvim',
  lazy = false,    -- load at start
  priority = 1000, -- load first
  config = function()
    require 'gruvbox'.setup {
      terminal_colors = true,
      undercurl = true,
      underline = true,
      bold = true,
      italic = {
        strings = false,
        emphasis = true,
        comments = true,
        operators = false,
        folds = true,
      },
      strikethrough = true,
      invert_selection = false,
      invert_signs = false,
      invert_tabline = false,
      invert_intend_guides = false,
      inverse = true,
      contrast = 'hard',
      palette_overrides = {},
      overrides = {},
      dim_inactive = false,
      transparent_mode = false,
    }

    vim.cmd [[colorscheme gruvbox]]
    vim.o.background = 'dark'

    local marked = vim.api.nvim_get_hl(0, { name = 'PMenu' })
    vim.api.nvim_set_hl(
      0,
      'LspSignatureActiveParameter',
      { fg = marked.fg, bg = marked.bg, bold = true }
    )
  end,
}
