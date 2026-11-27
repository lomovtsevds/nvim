return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- Иконки файлов (нужен Nerd Font)
    "MunifTanjim/nui.nvim",
  },
  cmd = "Neotree",
  keys = {
    { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "File Explorer" },
    -- { "<leader>o", "<cmd>Neotree focus<cr>", desc = "Фокус на дерево файлов" },

  },
  opts = {
    close_if_last_window = true, -- Закрывать Neovim, если осталось только окно neo-tree
    popup_border_style = "rounded",

    filesystem = {
      follow_current_file = {
        enabled = true, -- Highlight the currently active file in the tree
      },
      use_libuv_file_watcher = true, -- Auto-refresh tree on external file changes
      filtered_items = {
        visible = false,
        hide_dotfiles = false, -- Show hidden files (.env, .gitignore, etc.)
        hide_gitignored = true, -- Hide files listed in .gitignore
        hide_by_name = {
          ".git",
          "node_modules",
        },
      },
      window = {
        width = 32,
        mappings = {
          ["<space>"] = "none", -- Free up space so it doesn't conflict with <leader>
          ["h"] = "parent_or_close", -- Close folder or jump to parent folder
          ["l"] = "child_or_open", -- Open file, expand folder, or move to first child
          ["Y"] = "copy_selector", -- Open menu to copy path/name to clipboard
          ["F"] = "fzf_in_dir", -- Search files via fzf-lua inside hovered directory
          ["G"] = "fzf_grep_in_dir", -- Live grep via fzf-lua inside hovered directory
        },
      },
      commands = {
        -- Close folder if expanded, otherwise move cursor to parent folder
        parent_or_close = function(state)
          local node = state.tree:get_node()
          if node.type == "directory" and node:is_expanded() then
            require("neo-tree.sources.filesystem").toggle_directory(state, node)
          else
            require("neo-tree.ui.renderer").focus_node(state, node:get_parent_id())
          end
        end,

        -- Expand folder (or jump inside if already open) or open file
        child_or_open = function(state)
          local node = state.tree:get_node()
          if node.type == "directory" then
            if not node:is_expanded() then
              require("neo-tree.sources.filesystem").toggle_directory(state, node)
            elseif node:has_children() then
              require("neo-tree.ui.renderer").focus_node(state, node:get_child_ids()[1])
            end
          else
            require("neo-tree.sources.filesystem.commands").open(state)
          end
        end,

        -- AstroNvim-style selector to copy file/folder name or path
        copy_selector = function(state)
          local node = state.tree:get_node()
          local filepath = node:get_id()
          local filename = node.name
          local modify = vim.fn.fnamemodify

          local results = {
            filepath,
            modify(filepath, ":."),
            modify(filepath, ":~"),
            filename,
            modify(filename, ":r"),
            modify(filename, ":e"),
          }

          local messages = {
            "Absolute path: " .. results[1],
            "Path relative to CWD: " .. results[2],
            "Path relative to HOME: " .. results[3],
            "Filename: " .. results[4],
            "Filename without extension: " .. results[5],
            "Extension of the filename: " .. results[6],
          }

          vim.ui.select({
            "1. Absolute path: " .. results[1],
            "2. Path relative to CWD: " .. results[2],
            "3. Path relative to HOME: " .. results[3],
            "4. Filename: " .. results[4],
            "5. Filename without extension: " .. results[5],
            "6. Extension of the filename: " .. results[6],
          }, { prompt = "Choose to copy to clipboard:" }, function(choice)
            if not choice then
              return
            end
            local i = tonumber(choice:sub(1, 1))
            local result = results[i]
            vim.fn.setreg("+", result)
            vim.fn.setreg("*", result)
            vim.notify("Copied: " .. result)
          end)
        end,

        -- Find files inside the directory under the cursor
        fzf_in_dir = function(state)
          local node = state.tree:get_node()
          local path = node:get_id()
          if node.type == "file" then
            path = vim.fn.fnamemodify(path, ":h")
          end
          require("fzf-lua").files({ cwd = path })
        end,

        -- Live grep inside the directory under the cursor
        fzf_grep_in_dir = function(state)
          local node = state.tree:get_node()
          local path = node:get_id()
          if node.type == "file" then
            path = vim.fn.fnamemodify(path, ":h")
          end
          require("fzf-lua").live_grep({ cwd = path })
        end,
      },
    },

    default_component_configs = {
      indent = {
        with_expanders = true, -- Show expand/collapse arrows on folders
      },
    },
  },
}

