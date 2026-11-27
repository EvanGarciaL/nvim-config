-- User commands!
vim.api.nvim_create_user_command(
    'ReloadConfig',
    function()
        -- Unload all config modules
        for name, _ in pairs(package.loaded) do
            if (vim.startswith(name, "config.") or name == "config") and name ~= "config.lazynvim" then
                package.loaded[name] = nil
            end
        end
        -- Reload root init.lua file
        vim.cmd.source(vim.fn.stdpath("config") .. "/init.lua")
    end,
    {
        desc = "Reload nvim config"
    })
