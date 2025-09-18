return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = "nvim-tree/nvim-web-devicons",
  config = function()
    require("bufferline").setup({
      options = {
        mode = "buffers", -- only show buffers, not tabs
        numbers = "none",
        close_command = "bdelete! %d",
        right_mouse_command = "bdelete! %d",
        left_mouse_command = "buffer %d",
        middle_mouse_command = nil,
        show_buffer_icons = true,
        show_buffer_close_icons = true,
        show_close_icon = true,
        show_tab_indicators = true,
        show_duplicate_prefix = true,
        persist_buffer_sort = true,
        separator_style = "thin",
        enforce_regular_tabs = false,
        always_show_bufferline = true,
        get_element_icon = function(element)
          return require('nvim-web-devicons').get_icon(element.name, element.extension, { default = false })
        end,
        sort_by = "insert_after_current",
        diagnostics = false,
        custom_filter = function(buf_number, buf_numbers)
          -- Only show buffers that are actually loaded
          return vim.api.nvim_buf_is_loaded(buf_number)
        end,
      },
    })
  end
}
