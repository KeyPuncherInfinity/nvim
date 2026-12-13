local M = {
    "mason-org/mason.nvim",
    lazy = false,
}

M.init = function ()
    local ms = require("mason")
    ms.setup()
end

return M
