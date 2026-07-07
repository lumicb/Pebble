-- src/gui.lua
local UserInputService = game:GetService("UserInputService")
local Animation = require(script.Parent.animation) -- Adjust path based on your environment

local Gui = {}

function Gui:CreateBaseWindow(titleText)
    -- Core ScreenGui Wrapper
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "PebbleHub"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    -- Handle Executor Environment Protections smoothly
    if gethui then ScreenGui.Parent = gethui()
    elseif syn and syn.protect_gui then syn.protect_gui(ScreenGui) ScreenGui.Parent = game:GetService("CoreGui")
    else ScreenGui.Parent = game:GetService("CoreGui") end

    -- Glassy Main Window
    local MainWindow = Instance.new("Frame")
    MainWindow.Name = "MainWindow"
    MainWindow.BackgroundColor3 = Color3.fromRGB(245, 245, 250) -- Soft, smooth white pebble tint
    MainWindow.BackgroundTransparency = 0.2
    MainWindow.BorderSizePixel = 0
    MainWindow.Position = UDim2.new(0.5, -225, 0.5, -150)
    
    -- Store the target size for the pop-in animation
    MainWindow:SetAttribute("TargetSize", UDim2.new(0, 450, 0, 300))
    MainWindow.Parent = ScreenGui

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 14) -- Perfectly rounded edges like a smooth pebble
    Corner.Parent = MainWindow

    local Border = Instance.new("UIStroke")
    Border.Thickness = 1.5
    Border.Color = Color3.fromRGB(255, 255, 255)
    Border.Transparency = 0.3
    Border.Parent = MainWindow

    -- Title Bar (OS Vibe)
    local TopBar = Instance.new("Frame")
    TopBar.Name = "TopBar"
    TopBar.Size = UDim2.new(1, 0, 0, 40)
    TopBar.BackgroundTransparency = 1
    TopBar.Parent = MainWindow

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, -100, 1, 0)
    Title.Position = UDim2.new(0, 16, 0, 0)
    Title.BackgroundTransparency = 1
    Title.Text = titleText or "Pebble Hub :3"
    Title.TextColor3 = Color3.fromRGB(70, 70, 85)
    Title.Font = Enum.Font.FredokaOne
    Title.TextSize = 16
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = TopBar

    -- Modern Content Scrolling List
    local ContentFrame = Instance.new("ScrollingFrame")
    ContentFrame.Name = "Content"
    ContentFrame.Size = UDim2.new(1, -24, 1, -55)
    ContentFrame.Position = UDim2.new(0, 12, 0, 45)
    ContentFrame.BackgroundTransparency = 1
    ContentFrame.BorderSizePixel = 0
    ContentFrame.ScrollBarThickness = 2
    ContentFrame.ScrollBarImageColor3 = Color3.fromRGB(180, 180, 200)
    ContentFrame.Parent = MainWindow

    -- UIListLayout: Crucial for making modules stack neatly automatically
    local Layout = Instance.new("UIListLayout")
    Layout.SortOrder = Enum.SortOrder.LayoutOrder
    Layout.Padding = UDim.new(0, 8) -- Spaces out buttons/toggles neatly
    Layout.Parent = ContentFrame

    -- Dragging Logic for both PC & Mobile Touch
    local dragging, dragInput, dragStart, startPos
    TopBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = MainWindow.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    TopBar.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            MainWindow.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)

    -- Trigger the intro animation right when it's built!
    Animation:PopIn(MainWindow)

    return MainWindow, ContentFrame
end

return Gui