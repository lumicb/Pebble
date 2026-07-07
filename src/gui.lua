-- src/gui.lua
local UserInputService = game:GetService("UserInputService")
local Gui = {}

function Gui:CreateBaseWindow(titleText, Theme, Animation)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "Pebble_Core"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    
    if gethui then ScreenGui.Parent = gethui()
    elseif syn and syn.protect_gui then syn.protect_gui(ScreenGui) ScreenGui.Parent = game:GetService("CoreGui")
    else ScreenGui.Parent = game:GetService("CoreGui") end

    -- Core Window Frame
    local MainWindow = Instance.new("Frame")
    MainWindow.Name = "MainWindow"
    MainWindow.BackgroundColor3 = Theme.Background
    MainWindow.BackgroundTransparency = 0.15
    MainWindow.BorderSizePixel = 0
    MainWindow.Position = UDim2.new(0.5, -235, 0.5, -160)
    MainWindow.Visible = false
    MainWindow.Parent = ScreenGui

    local MainCorner = Instance.new("UICorner")
    MainCorner.CornerRadius = UDim.new(0, 16)
    MainCorner.Parent = MainWindow

    local Border = Instance.new("UIStroke")
    Border.Thickness = 1.5
    Border.Color = Theme.White
    Border.Transparency = 0.4
    Border.Parent = MainWindow

    -- Header OS Bar
    local TopBar = Instance.new("Frame")
    TopBar.Name = "TopBar"
    TopBar.Size = UDim2.new(1, 0, 0, 42)
    TopBar.BackgroundTransparency = 1
    TopBar.Parent = MainWindow

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, -100, 1, 0)
    Title.Position = UDim2.new(0, 16, 0, 0)
    Title.BackgroundTransparency = 1
    Title.Text = titleText
    Title.TextColor3 = Theme.TextDark
    Title.Font = Theme.Font
    Title.TextSize = 16
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = TopBar

    -- Sidebar container for navigation tabs
    local TabSidebar = Instance.new("Frame")
    TabSidebar.Name = "TabSidebar"
    TabSidebar.Size = UDim2.new(0, 130, 1, -56)
    TabSidebar.Position = UDim2.new(0, 12, 0, 46)
    TabSidebar.BackgroundTransparency = 0.95
    TabSidebar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    TabSidebar.Parent = MainWindow

    local SideCorner = Instance.new("UICorner")
    SideCorner.CornerRadius = UDim.new(0, 10)
    SideCorner.Parent = TabSidebar

    local SideLayout = Instance.new("UIListLayout")
    SideLayout.SortOrder = Enum.SortOrder.LayoutOrder
    SideLayout.Padding = UDim.new(0, 6)
    SideLayout.Parent = TabSidebar

    -- Outer sheet container holding page frames
    local ElementsContainer = Instance.new("Frame")
    ElementsContainer.Name = "ElementsContainer"
    ElementsContainer.Size = UDim2.new(1, -164, 1, -56)
    ElementsContainer.Position = UDim2.new(0, 152, 0, 46)
    ElementsContainer.BackgroundTransparency = 1
    ElementsContainer.Parent = MainWindow

    -- Drag System Support for PC & Touch Screens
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

    -- Loading Screen Setup
    local Loader = Instance.new("Frame")
    Loader.Size = UDim2.new(0, 320, 0, 180)
    Loader.Position = UDim2.new(0.5, -160, 0.5, -90)
    Loader.BackgroundColor3 = Theme.White
    Loader.Parent = ScreenGui

    local LoadCorner = Instance.new("UICorner")
    LoadCorner.CornerRadius = UDim.new(0, 16)
    LoadCorner.Parent = Loader

    local Grad = Instance.new("UIGradient")
    Grad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Theme.GradientStart), ColorSequenceKeypoint.new(1, Theme.GradientEnd)})
    Grad.Rotation = 45
    Grad.Parent = Loader

    local LoadLabel = Instance.new("TextLabel")
    LoadLabel.Size = UDim2.new(1, 0, 0, 40)
    LoadLabel.Position = UDim2.new(0, 0, 0, 55)
    LoadLabel.BackgroundTransparency = 1
    LoadLabel.Text = "Pebble is waking up... :3"
    LoadLabel.Font = Theme.Font
    LoadLabel.TextSize = 18
    LoadLabel.TextColor3 = Theme.TextDark
    LoadLabel.Parent = Loader

    local Track = Instance.new("Frame")
    Track.Size = UDim2.new(0, 240, 0, 6)
    Track.Position = UDim2.new(0.5, -120, 0, 115)
    Track.BackgroundColor3 = Theme.White
    Track.BackgroundTransparency = 0.4
    Track.Parent = Loader
    Instance.new("UICorner", Track).CornerRadius = UDim.new(1, 0)

    local Bar = Instance.new("Frame")
    Bar.Size = UDim2.new(0, 0, 1, 0)
    Bar.BackgroundColor3 = Theme.TextDark
    Bar.BorderSizePixel = 0
    Bar.Parent = Track
    Instance.new("UICorner", Bar).CornerRadius = UDim.new(1, 0)

    local fill = game:GetService("TweenService"):Create(Bar, TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.new(1, 0, 1, 0)})
    fill:Play()
    fill.Completed:Connect(function()
        Animation:Fade(Loader, 0.3, {BackgroundTransparency = 1})
        Animation:Fade(LoadLabel, 0.3, {TextTransparency = 1})
        Animation:Fade(Track, 0.3, {BackgroundTransparency = 1})
        local lastFade = Animation:Fade(Bar, 0.3, {BackgroundTransparency = 1})
        
        lastFade.Completed:Connect(function()
            Loader:Destroy()
            Animation:PopIn(MainWindow, UDim2.new(0, 470, 0, 320))
        end)
    end)

    return MainWindow, ElementsContainer, TabSidebar
end

function Gui:CreateTabElements(name, TabSidebar, ElementsContainer, Theme, Animation)
    local TabButton = Instance.new("TextButton")
    TabButton.Name = name .. "_Tab"
    TabButton.Size = UDim2.new(1, -12, 0, 34)
    TabButton.BackgroundColor3 = Theme.White
    TabButton.BackgroundTransparency = 1
    TabButton.Text = "  " .. name
    TabButton.Font = Theme.Font
    TabButton.TextSize = 13
    TabButton.TextColor3 = Theme.TextDark
    TabButton.TextXAlignment = Enum.TextXAlignment.Left
    TabButton.Parent = TabSidebar

    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 8)
    ButtonCorner.Parent = TabButton

    -- Scrolling Frame Panel for items belonging to this specific tab
    local PageFrame = Instance.new("ScrollingFrame")
    PageFrame.Name = name .. "_Page"
    PageFrame.Size = UDim2.new(1, 0, 1, 0)
    PageFrame.BackgroundTransparency = 1
    PageFrame.BorderSizePixel = 0
    PageFrame.ScrollBarThickness = 2
    PageFrame.ScrollBarImageColor3 = Theme.GradientStart
    PageFrame.Visible = false
    PageFrame.Parent = ElementsContainer

    local PageLayout = Instance.new("UIListLayout")
    PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
    PageLayout.Padding = UDim.new(0, 8)
    PageLayout.Parent = PageFrame

    return TabButton, PageFrame
end

return Gui