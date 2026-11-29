return {
    -- 1. Better Lua LSP support for Neovim config editing
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
                { path = "snacks.nvim",        words = { "Snacks" } },
            },
        },
    },

    -- 2. Main LSP configuration + Mason installer
    {
        "neovim/nvim-lspconfig",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",
            "saghen/blink.cmp",
        },
        config = function()
            require("mason").setup({
                ui = {
                    border = "rounded",
                    icons = {
                        package_installed = "✓",
                        package_pending = "➜",
                        package_uninstalled = "✗",
                    },
                },
            })

            -- Servers installed automatically via Mason (C/C++, Python, Lua)
            local servers = {
                "clangd",
                "basedpyright",
                "lua_ls",
                "bashls",
                "autotools_ls",
                "neocmake",
            }

            local capabilities = require("blink.cmp").get_lsp_capabilities()

            require("mason-lspconfig").setup({
                ensure_installed = servers,
                automatic_enable = true,
            })

            -- Global capabilities for all LSP servers
            vim.lsp.config("*", {
                capabilities = capabilities,
            })

            -- C / C++ (clangd)
            vim.lsp.config("clangd", {
                cmd = {
                    "clangd",
                    "--background-index",
                    "--clang-tidy",
                    "--header-insertion=iwyu",
                    "--completion-style=detailed",
                    "--function-arg-placeholders=1",
                },
            })

            -- Python (pyright)
            vim.lsp.config("pyright", {
                settings = {
                    python = {
                        analysis = {
                            autoSearchPaths = true,
                            useLibraryCodeForTypes = true,
                            diagnosticMode = "openFilesOnly",
                        },
                    },
                },
            })

            -- Lua (for Neovim config)
            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        diagnostics = {
                            globals = { "vim" },
                        },
                        workspace = {
                            checkThirdParty = false,
                        },
                    },
                },
            })

            -- GDScript (connects directly to running Godot Engine on port 6005)
            vim.lsp.config("gdscript", {
                cmd = vim.lsp.rpc.connect("127.0.0.1", 6005),
            })
            vim.lsp.enable("gdscript")

            -- Diagnostic icons and floating window styling
            vim.diagnostic.config({
                virtual_text = {
                    prefix = "●",
                },
                severity_sort = true,
                float = {
                    border = "rounded",
                    source = "if_many",
                },
                signs = {
                    text = {
                        [vim.diagnostic.severity.ERROR] = " ",
                        [vim.diagnostic.severity.WARN] = " ",
                        [vim.diagnostic.severity.INFO] = " ",
                        [vim.diagnostic.severity.HINT] = " ",
                    },
                },
            })

            -- LSP keymaps attached only when an LSP server is active in the buffer
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
                callback = function(ev)
                    local map = function(mode, lhs, rhs, desc)
                        vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = "LSP: " .. desc })
                    end

                    -- Navigation (integrated with fzf-lua)
                    map("n", "gd", "<cmd>FzfLua lsp_definitions<cr>", "Go to definition")
                    map("n", "gr", "<cmd>FzfLua lsp_references<cr>", "Go to references")
                    map("n", "gi", "<cmd>FzfLua lsp_implementations<cr>", "Go to implementation")
                    map("n", "gt", "<cmd>FzfLua lsp_typedefs<cr>", "Go to type definition")

                    -- Switch between .cpp and .h files (especially useful for clangd)
                    map("n", "<leader>ch", "<cmd>LspClangdSwitchSourceHeader<cr>", "Switch source/header (C/C++)")

                    -- Documentation & Actions
                    map("n", "K", function()
                        vim.lsp.buf.hover({ border = "rounded" })
                    end, "Hover documentation")
                    map("n", "<leader>ca", vim.lsp.buf.code_action, "Code action")
                    map("v", "<leader>ca", vim.lsp.buf.code_action, "Code action")
                    map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")

                    -- Diagnostics
                    map("n", "<leader>cd", vim.diagnostic.open_float, "Line diagnostics")
                    map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end,
                        "Previous diagnostic")
                    map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Next diagnostic")
                    map("n", "<leader>xx", "<cmd>FzfLua diagnostics_document<cr>", "Document diagnostics")
                    map("n", "<leader>xX", "<cmd>FzfLua diagnostics_workspace<cr>", "Workspace diagnostics")
                end,
            })
        end,
    },
}
