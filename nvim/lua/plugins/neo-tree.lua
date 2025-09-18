return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("neo-tree").setup({
      close_if_last_window = false,
      popup_border_style = "rounded",
      enable_git_status = true,
      enable_diagnostics = true,
      open_files_do_not_replace_types = { "terminal", "trouble", "qf" },
      sort_case_insensitive = false,
      retain_hidden_root_indent = false,
      sources = { "filesystem", "buffers", "git_status" },
      source_selector = {
        winbar = false,
        statusline = false,
        show_scrolled_off_parent_node = false,
        sources = {
          { source = "filesystem" },
          { source = "buffers" },
          { source = "git_status" },
        },
      },
      
      default_component_configs = {
        container = {
          enable_character_fade = true
        },
        indent = {
          indent_size = 2,
          padding = 1,
          with_markers = true,
          indent_marker = "│",
          last_indent_marker = "└",
          highlight = "NeoTreeIndentMarker",
          with_expanders = nil,
          expander_collapsed = "",
          expander_expanded = "",
          expander_highlight = "NeoTreeExpander",
        },
        icon = {
          folder_closed = "",
          folder_open = "",
          folder_empty = "󰜌",
          default = "*",
          highlight = "NeoTreeFileIcon"
        },
        modified = {
          symbol = "[+]",
          highlight = "NeoTreeModified",
        },
        name = {
          trailing_slash = false,
          use_git_status_colors = true,
          highlight = "NeoTreeFileName",
        },
        git_status = {
          symbols = {
            added     = "",
            modified  = "",
            deleted   = "✖",
            renamed   = "󰁕",
            untracked = "",
            ignored   = "",
            unstaged  = "󰄱",
            staged    = "",
            conflict  = "",
          }
        },
      },
      
      window = {
        position = "left",
        width = 40,
        mapping_options = {
          noremap = true,
          nowait = true,
        },
        same_level = false,
        insert_as = "child",
        auto_expand_width = false,
        mappings = {
          ["<space>"] = {
            "toggle_node",
            nowait = false,
          },
          ["<2-LeftMouse>"] = "open",
          ["<cr>"] = "open",
          ["<esc>"] = "cancel",
          ["P"] = { "toggle_preview", config = { use_float = true, use_image_nvim = true } },
          ["l"] = "focus_preview",
          ["S"] = "open_split",
          ["s"] = "open_vsplit",
          ["t"] = "open_tabnew",
          ["w"] = "open_with_window_picker",
          ["C"] = "close_node",
          ["z"] = "close_all_nodes",
          ["a"] = {
            "add",
            config = {
              show_path = "none"
            }
          },
          ["A"] = "add_directory",
          ["d"] = "delete",
          ["r"] = "rename",
          ["y"] = "copy_to_clipboard",
          ["x"] = "cut_to_clipboard",
          ["p"] = "paste_from_clipboard",
          ["c"] = "copy",
          ["m"] = "move",
          ["q"] = "close_window",
          ["R"] = "refresh",
          ["?"] = "show_help",
          ["<"] = "prev_source",
          [">"] = "next_source",
          ["i"] = "show_file_details",
        }
      },
      
      nesting_rules = {},
      
      filesystem = {
        filtered_items = {
          visible = false,
          hide_dotfiles = true,
          hide_gitignored = true,
          hide_hidden = true,
          hide_by_name = {
            --"node_modules"
          },
          hide_by_pattern = {
            --"*.meta",
            --"*/src/*/tsconfig.json",
          },
          always_show = {
            --".gitignored",
          },
          never_show = {
            --".DS_Store",
            --"thumbs.db"
          },
          never_show_by_pattern = {
            --".null-ls_*",
          },
        },
        follow_current_file = {
          enabled = true,
          leave_dirs_open = true,
        },
        group_empty_dirs = false,
        hijack_netrw_behavior = "open_default",
        use_libuv_file_watcher = false,
        window = {
          mappings = {
            ["<bs>"] = "navigate_up",
            ["."] = "set_root",
            ["H"] = "toggle_hidden",
            ["/"] = "fuzzy_finder",
            ["D"] = "fuzzy_finder_directory",
            ["#"] = "fuzzy_sorter",
            ["f"] = "filter_on_submit",
            ["<c-x>"] = "clear_filter",
            ["[g"] = "prev_git_modified",
            ["]g"] = "next_git_modified",
            ["o"] = { "show_help", nowait=false, config = { title = "Order by", prefix_key = "o" }},
            ["oc"] = { "order_by_created", nowait = false },
            ["od"] = { "order_by_diagnostics", nowait = false },
            ["om"] = { "order_by_modified", nowait = false },
            ["on"] = { "order_by_name", nowait = false },
            ["os"] = { "order_by_size", nowait = false },
            ["ot"] = { "order_by_type", nowait = false },
          },
          fuzzy_finder_mappings = {
            ["<down>"] = "move_cursor_down",
            ["<C-n>"] = "move_cursor_down",
            ["<up>"] = "move_cursor_up",
            ["<C-p>"] = "move_cursor_up",
          },
        },

        commands = {}
      },
      
      buffers = {
        follow_current_file = {
          enabled = true,
          leave_dirs_open = false,
        },
        group_empty_dirs = true,
        show_unloaded = true,
        window = {
          mappings = {
            ["bd"] = "buffer_delete",
            ["<bs>"] = "navigate_up",
            ["."] = "set_root",
            ["o"] = { "show_help", nowait=false, config = { title = "Order by", prefix_key = "o" }},
            ["oc"] = { "order_by_created", nowait = false },
            ["od"] = { "order_by_diagnostics", nowait = false },
            ["om"] = { "order_by_modified", nowait = false },
            ["on"] = { "order_by_name", nowait = false },
            ["os"] = { "order_by_size", nowait = false },
            ["ot"] = { "order_by_type", nowait = false },
          }
        },
      },
      
      git_status = {
        window = {
          position = "float",
          mappings = {
            ["A"]  = "git_add_all",
            ["gu"] = "git_unstage_file",
            ["ga"] = "git_add_file",
            ["gr"] = "git_revert_file",
            ["gc"] = "git_commit",
            ["gp"] = "git_push",
            ["gg"] = "git_commit_and_push",
            ["o"] = { "show_help", nowait=false, config = { title = "Order by", prefix_key = "o" }},
            ["oc"] = { "order_by_created", nowait = false },
            ["od"] = { "order_by_diagnostics", nowait = false },
            ["om"] = { "order_by_modified", nowait = false },
            ["on"] = { "order_by_name", nowait = false },
            ["os"] = { "order_by_size", nowait = false },
            ["ot"] = { "order_by_type", nowait = false },
          }
        }
      }
    })

    -- Key mappings
    vim.keymap.set('n', '<leader>n', '<cmd>Neotree focus<cr>', { desc = 'Open/Focus Neo-tree' })
    vim.keymap.set('n', '<leader>nn', '<cmd>Neotree close<cr>', { desc = 'Close Neo-tree' })

    -- Auto-open Neo-tree when starting Neovim in a directory
    vim.api.nvim_create_autocmd("VimEnter", {
      callback = function(data)
        -- Check if we started with a directory
        local directory = vim.fn.isdirectory(data.file) == 1
        
        -- Check if we started with no arguments (current directory)
        local no_name = data.file == "" and vim.bo[data.buf].buftype == ""
        
        if directory or no_name then
          -- Open Neo-tree and focus on it
          require("neo-tree.command").execute({ action = "focus" })
        end
      end
    })

    -- Global state to track if neo-tree should be open
    vim.g.neo_tree_should_be_open = false
    
    -- Track Neo-tree state changes
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "neo-tree",
      callback = function()
        vim.g.neo_tree_should_be_open = true
      end
    })
    
    -- Persist Neo-tree across tab changes
    vim.api.nvim_create_autocmd("TabEnter", {
      callback = function()
        vim.schedule(function()
          if vim.g.neo_tree_should_be_open then
            -- Check if neo-tree is already open in this tab
            local neo_tree_open = false
            for _, winnr in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
              local bufnr = vim.api.nvim_win_get_buf(winnr)
              if vim.bo[bufnr].filetype == "neo-tree" then
                neo_tree_open = true
                break
              end
            end
            
            -- If neo-tree isn't open in this tab, open it
            if not neo_tree_open then
              require("neo-tree.command").execute({ action = "show", position = "left" })
            end
          end
        end)
      end
    })
    
    -- Update state when neo-tree is closed
    vim.api.nvim_create_autocmd("BufDelete", {
      callback = function(args)
        local buf = args.buf
        if vim.bo[buf].filetype == "neo-tree" then
          -- Check if this was the last neo-tree window across all tabs
          local has_neo_tree = false
          for _, tabpage in ipairs(vim.api.nvim_list_tabpages()) do
            for _, winnr in ipairs(vim.api.nvim_tabpage_list_wins(tabpage)) do
              local bufnr = vim.api.nvim_win_get_buf(winnr)
              if vim.bo[bufnr].filetype == "neo-tree" and bufnr ~= buf then
                has_neo_tree = true
                break
              end
            end
            if has_neo_tree then break end
          end
          
          if not has_neo_tree then
            vim.g.neo_tree_should_be_open = false
          end
        end
      end
    })
  end,
}
