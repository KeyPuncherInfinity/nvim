local setup_lua = require("scripts.setup_lua")
local setup_node = require("scripts.setup_node")

vim.api.nvim_create_user_command("SetupLua", setup_lua.setup, {
    desc = "Installs the lua interpreter as well as the luals language server",
})

vim.api.nvim_create_user_command("SetupNode", setup_node.setup, {
    desc = "Installs the nvm (Node Version Manager) as well as the tsc language server",
})
