local M = {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    build = ":TSUpdate"
}

M.config = function()
    local ts = require("nvim-treesitter")

    vim.api.nvim_create_autocmd("BufEnter",  {
        callback = function(args)
            local lang = vim.treesitter.language.get_lang(args.match)
            vim.notify(lang)
            -- if not lang then
            --     ts.install(
            -- end


            -- ts.install(ft):wait(60000)
            -- vim.treesitter.start()

            vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
            vim.wo[0][0].foldmethod = "expr"
            vim.bo.syntax = "ON"
        end
    })
end

return M
