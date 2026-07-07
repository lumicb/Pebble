-- Main.lua
local Pebble = {}
local Gui = require(script.src.gui)
-- local Modules = require(script.src.modules) -- We'll fill this in next

function Pebble:Init(options)
    options = options or {}
    local windowTitle = options.Name or "Pebble :3"
    
    local MainWindow, ContentFrame = Gui:CreateBaseWindow(windowTitle)
    
    -- The object returned to the user to build items inside the window
    local WindowAPI = {}
    
    -- When you build components in modules.lua, we hook them up here!
    function WindowAPI:AddButton(config)
        -- Example placeholder: Pass ContentFrame to modules layer
        print("Button added: " .. (config.Name or "Default"))
    end
    
    return WindowAPI
end

return Pebble