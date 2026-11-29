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
    init = function()
        local function set_neotree_hl()
            -- Option 1: Make folders bold (and keep theme's blue/directory color)
            vim.api.nvim_set_hl(0, "NeoTreeDirectoryName", { link = "Directory", bold = true })

            -- Option 2 (uncomment if you want a specific fixed blue color instead):
            -- vim.api.nvim_set_hl(0, "NeoTreeDirectoryName", { fg = "#89b4fa", bold = true })

            -- Make files regular weight (not bold)
            vim.api.nvim_set_hl(0, "NeoTreeFileName", { bold = false })
        end

        set_neotree_hl()
        vim.api.nvim_create_autocmd("ColorScheme", {
            callback = set_neotree_hl,
        })
    end,
    opts = {
        close_if_last_window = false, -- Закрывать Neovim, если осталось только окно neo-tree
        popup_border_style = "rounded",

        filesystem = {
            follow_current_file = {
                -- enabled = false,
                enabled = true,
            },
            -- use_libuv_file_watcher = true,
            use_libuv_file_watcher = false,
            filtered_items = {
                visible = false,
                hide_dotfiles = false,
                hide_gitignored = true,
                hide_by_name = {
                    ".git",
                    "node_modules",
                },
            },
            window = {
                width = 32,
                mappings = {
                    ["<space>"] = "none",
                    ["h"] = "parent_or_close",
                    ["l"] = "child_or_open",
                    ["Y"] = "copy_selector",
                    ["F"] = "fzf_in_dir",
                    ["W"] = "fzf_grep_in_dir",
                    -- Clear filter while keeping cursor focused on the currently selected folder/file
                    ["<M-CR>"] = "clear_filter_and_focus",
                    ["<C-f>"] = "clear_filter_and_focus",
                },
            },
            commands = {
                -- Clear active filter and jump straight to the hovered node in the full tree
                clear_filter_and_focus = function(state)
                    local node = state.tree:get_node()
                    if not node then
                        return
                    end
                    local target_path = node:get_id()

                    -- Clear the neo-tree filter
                    require("neo-tree.sources.filesystem.commands").clear_filter(state)

                    -- Wait a tick for the full tree to re-render, then expand and focus the target path
                    vim.defer_fn(function()
                        require("neo-tree.ui.renderer").focus_node(state, target_path, true)
                        -- If it's a directory, expand it so its files are immediately visible
                        local updated_node = state.tree:get_node()
                        if updated_node and updated_node.type == "directory" and not updated_node:is_expanded() then
                            require("neo-tree.sources.filesystem").toggle_directory(state, updated_node)
                        end
                    end, 50)
                end,
                parent_or_close = function(state)
                    local node = state.tree:get_node()
                    if node.type == "directory" and node:is_expanded() then
                        require("neo-tree.sources.filesystem").toggle_directory(state, node)
                    else
                        require("neo-tree.ui.renderer").focus_node(state, node:get_parent_id())
                    end
                end,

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

                copy_selector = function(state)
                    local node = state.tree:get_node()
                    local filepath = node:get_id()
                    local filename = node.name
                    local modify = vim.fn.fnamemodify

                    local choices = {
                        { label = "Absolute path: " .. filepath,               value = filepath },
                        { label = "Relative path: " .. modify(filepath, ":."), value = modify(filepath, ":.") },
                        { label = "Filename: " .. filename,                    value = filename },
                        { label = "Base: " .. modify(filename, ":r"),          value = modify(filename, ":r") },
                    }

                    local labels = vim.tbl_map(function(item)
                        return item.label
                    end, choices)

                    vim.ui.select(labels, { prompt = "Copy to clipboard:" }, function(choice, idx)
                        if not choice or not idx then
                            return
                        end
                        local result = choices[idx].value
                        vim.fn.setreg("+", result)
                        vim.fn.setreg("*", result)
                        vim.notify("Copied: " .. result)
                    end)
                end,

                fzf_in_dir = function(state)
                    local node = state.tree:get_node()
                    local path = node:get_id()
                    if node.type == "file" then
                        path = vim.fn.fnamemodify(path, ":h")
                    end
                    require("fzf-lua").files({ cwd = path })
                end,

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
                --   with_expanders = true, -- Keep expand/collapse arrows (> / v) for folders
                --   -- expander_collapsed = "",
                --   -- expander_expanded = "",
                --   -- expander_collapsed = "⮞",
                --   -- expander_expanded = "⮟",
                -- },
                -- -- Remove all file and folder icons
                -- icon = {
                --   folder_closed = "",
                --   folder_open = "",
                --   folder_empty = "",
                --   default = "",
                --   provider = function(icon, node)
                --     icon.text = ""
                --   end,
                -- },
                -- -- Customize or keep Git status symbols
                -- git_status = {
                --   symbols = {
                --     -- Change type (leave empty "" to hide)
                --     added     = "A", -- or "A"
                --     modified  = "M", -- or "M"
                --     deleted   = "D", -- or "D"
                --     renamed   = "R", -- or "R"
                --     -- Status type
                --     untracked = "", -- or "?"
                --     ignored   = "", -- or "I"
                --     unstaged  = "U", -- or "U"
                --     staged    = "", -- or "S"
                --     conflict  = "", -- or "C"
                --   },
            },
        },
    },
}
