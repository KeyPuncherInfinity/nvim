return {
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        main = "nvim-treesitter.configs",
        opts = {
            sync_install = true,
            auto_install = false,
            ensure_installed = {
               "c",
               "lua",
               "vimdoc",
               "javascript",
               "typescript",
               "tsx",
               "go",
            },
            highlight = {
                enable = true,
                additional_vim_regex_highlighting = true,
            },
            indent = {
                enable = true,
            },
        },
        config = function ()
            vim.wo.foldmethod = 'expr'
            vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'

            -- call vim.treesitter.start() when a new .go or .js buffer is opened
            vim.api.nvim_create_autocmd("BufEnter", {
                pattern = {
                    "*.*",
                },
                callback = function()
                    if vim.treesitter.start then
                        vim.treesitter.start()
                    end
                end,
            })
        end
    },
    {
        "nvim-treesitter/nvim-treesitter-context",
        lazy = false,
    },
    {
        "nvim-treesitter/nvim-treesitter-refactor",
        lazy = false,
        main = "nvim-treesitter.configs",
        opts = {
            refactor = {
                highlight_definitions = {
                    enable = true,
                    -- Set to false if you have an `updatetime` of ~100.
                    clear_on_cursor_move = true,
                },
                highlight_current_scope = {
                    enable = true,
                },
                smart_rename = {
                    enable = true,
                    keymaps = {
                        smart_rename = "grr",
                    },
                },
            },
        },
    },
}
