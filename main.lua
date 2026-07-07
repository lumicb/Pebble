-- main.lua
local Pebble = {}
local BaseURL = "https://raw.githubusercontent.com/lumicb/Pebble/refs/heads/main/src/"

local function fetchSource(fileName)
    local success, content = pcall(function()
        return game:HttpGet(BaseURL .. fileName)
    end)
    if not success or content:find("404: Not Found") then
        warn("[Pebble Error] Failed to fetch source for: " .. fileName)
        return nil
    end
    
    local clv, err = loadstring(content)
    if not clv then
        warn("[Pebble Compile Error] " .. fileName .. ": " .. tostring(err))
        return nil
    end
    
    return clv()
end

function Pebble:Init(options)
    options = options or {}
    local uiName = options.Name or "Pebble Hub :3"
    
    -- Dynamically download modules from your precise paths
    local Themes = fetchSource("themes.lua") or {}
    local Animation = fetchSource("animations.lua") or {} -- Fixed: animations.lua (plural)
    local Gui = fetchSource("gui.lua") or {}
    local Modules = fetchSource("modules.lua") or {}
    
    if not Gui.CreateBaseWindow then
        error("[Pebble Fatal] Core GUI engine failed to load. Check file paths or compilation.")
    end
    
    -- Build the Window interface
    local MainWindow, ElementsContainer, TabSidebar = Gui:CreateBaseWindow(uiName, Themes, Animation)
    
    local WindowAPI = {
        CurrentTab = nil,
        Tabs = {}
    }
    
    function WindowAPI:CreateTab(tabName)
        local TabButton, PageFrame = Gui:CreateTabElements(tabName, TabSidebar, ElementsContainer, Themes, Animation)
        
        -- Default to the first created tab being active
        if not WindowAPI.CurrentTab then
            WindowAPI.CurrentTab = PageFrame
            PageFrame.Visible = true
            TabButton.BackgroundTransparency = 0.85
        end
        
        -- Hook click events to flip tab visibility sheets
        TabButton.MouseButton1Click:Connect(function()
            for _, page in pairs(WindowAPI.Tabs) do
                page.Frame.Visible = false
                page.Button.BackgroundTransparency = 1
            end
            PageFrame.Visible = true
            TabButton.BackgroundTransparency = 0.85
        end)
        
        local PageAPI = {}
        
        -- Mount element helpers from modules.lua dynamically
        function PageAPI:AddButton(config)
            return Modules:CreateButton(PageFrame, config, Themes, Animation)
        end
        
        function PageAPI:AddToggle(config)
            return Modules:CreateToggle(PageFrame, config, Themes, Animation)
        end
        
        table.insert(WindowAPI.Tabs, { Button = TabButton, Frame = PageFrame })
        return PageAPI
    end
    
    return WindowAPI
end

return Pebble