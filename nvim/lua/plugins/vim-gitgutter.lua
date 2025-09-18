return {
  "airblade/vim-gitgutter",
  config = function()
    -- Configuration options
    vim.g.gitgutter_map_keys = 0  -- Disable default keymaps to avoid conflicts
    vim.g.gitgutter_sign_added = '+'
    vim.g.gitgutter_sign_modified = '~'
    vim.g.gitgutter_sign_removed = '_'
    vim.g.gitgutter_sign_removed_first_line = '‾'
    vim.g.gitgutter_sign_modified_removed = '~_'
    vim.g.gitgutter_preview_win_floating = 1
    vim.g.gitgutter_use_location_list = 0
    
    -- Custom keymaps
    vim.keymap.set('n', '[c', '<Plug>(GitGutterPrevHunk)', { desc = 'Previous Git hunk' })
    vim.keymap.set('n', ']c', '<Plug>(GitGutterNextHunk)', { desc = 'Next Git hunk' })
    vim.keymap.set('n', '<leader>hs', '<Plug>(GitGutterStageHunk)', { desc = 'Stage Git hunk' })
    vim.keymap.set('n', '<leader>hu', '<Plug>(GitGutterUndoHunk)', { desc = 'Undo Git hunk' })
    vim.keymap.set('n', '<leader>hp', '<Plug>(GitGutterPreviewHunk)', { desc = 'Preview Git hunk' })
    
    -- Text objects for hunks
    vim.keymap.set('o', 'ih', '<Plug>(GitGutterTextObjectInnerPending)', { desc = 'Inner Git hunk' })
    vim.keymap.set('o', 'ah', '<Plug>(GitGutterTextObjectOuterPending)', { desc = 'Around Git hunk' })
    vim.keymap.set('x', 'ih', '<Plug>(GitGutterTextObjectInnerVisual)', { desc = 'Inner Git hunk' })
    vim.keymap.set('x', 'ah', '<Plug>(GitGutterTextObjectOuterVisual)', { desc = 'Around Git hunk' })
    
    -- Toggle commands
    vim.keymap.set('n', '<leader>gt', '<cmd>GitGutterToggle<cr>', { desc = 'Toggle GitGutter' })
    vim.keymap.set('n', '<leader>gf', '<cmd>GitGutterFold<cr>', { desc = 'GitGutter fold unchanged lines' })
  end
}
