local M = {}

local function install_lua()
    local t = os.time()

    if vim.fn.executable("wget") == 0 then
        vim.notify("wget is missing", vim.log.levels.ERROR)
        return
    end

    if vim.fn.executable("tar") == 0 then
        vim.notify("tar is missing", vim.log.levels.ERROR)
        return
    end

    local tmpdir = vim.uv.os_tmpdir()
    local luadir = tmpdir .. "/lua-5.5.1-" .. t
    local luatar = luadir .. "/lua-5.5.1.tar.gz"
    local extract = luadir .. "/lua-5.5.1"

    vim.notify("Creating temp directory " .. luadir, vim.log.levels.TRACE)
    local result = vim.system({"mkdir", "-p", luadir}):wait()
    if result.code ~= 1 then
        error(result.stderr)
    end

    vim.notify("Downloading lua tarball " .. luadir , vim.log.levels.TRACE)
    local success, err = vim.system({"wget", "https://www.lua.org/ftp/lua-5.5.1.tar.gz", "-P",  luadir})
    if not success then
        error(err)
    end

    vim.notify("Extracting tar ball " .. luatar, vim.log.levels.TRACE)
    success, err = vim.system({"tar", "-C", luadir, "-zxf", "luatar"})
    success, err = vim.system({})
    if not success then
        error(err)
    end

    vim.notify("Installing lua " .. extract, vim.log.levels.TRACE)
    -- success, err = vim.system("make -C " .. extract .. " all install INSTALL_TOP=$HOME/.local")
    success, err = vim.system({"make -C", extract, "all", "install", "INSTALL_TOP=$HOME/.local"})
    if not success then
        error(err)
    end
end

local function install_luals()
    vim.fn.execute("MasonInstall lua-language-server")
end

function M.setup()
    print("Installing lua interpreter and luals language server")

    install_lua()
    vim.notify("Installed lua", vim.log.levels.TRACE)

    install_luals()
    vim.notify("Installed lua language server", vim.log.levels.TRACE)
end

return M
