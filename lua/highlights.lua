local M = {}

M.setup = function()
  -- Diagnostic float window
  vim.cmd([[
    set signcolumn=yes
    autocmd CursorHold * lua vim.diagnostic.open_float(nil, {focusable = false})
  ]])

  -- QuickScope highlights
  vim.cmd("highlight QuickScopePrimary guifg='#ff00ff' gui=underline ctermfg=200 cterm=underline")
  -- Sneak highlights
  vim.cmd("highlight! Sneak guifg=white guibg=red ctermfg=white ctermbg=red")
  vim.cmd("highlight! SneakCurrent guifg=white guibg=green ctermfg=black ctermbg=green")
  vim.cmd("highlight! SneakScope guifg=red guibg=yellow ctermfg=red ctermbg=yellow")
end

return M
