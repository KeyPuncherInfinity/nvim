local M = {}

local function install_nvm()
    if vim.fn.executable("wget") == 0 then
        vim.notify("wget is missing", vim.log.levels.ERROR)
        return
    end

    vim.notify("Installing nvim ", vim.log.levels.TRACE)
    vim.fn.execute("!wget -qO- https://raw.githubusercontent.com/nvm-sh/nvm/v0.41.0/install.sh | bash")
    vim.fn.execute("!nvm install --lts")
end

local function install_tscls()
    vim.fn.execute("MasonInstall tsc")
end

function M.setup()
    print("Installing nvm and tsc language server")

    install_nvm()
    vim.notify("Installed nvm", vim.log.levels.TRACE)

    install_tscls()
    vim.notify("Installed tsc language server", vim.log.levels.TRACE)
end

return M
