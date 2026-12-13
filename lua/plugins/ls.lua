local M = {
    "neovim/nvim-lspconfig",
    lazy = false,
}

M.init = function ()
    vim.lsp.enable("lua_ls")
    vim.lsp.enable("tsc")
end

return M
