-- src/modules.lua
local Modules = {}

function Modules:CreateButton(parentPage, config, Theme, Animation)
    local btnName = config.Name or "Button"
    local callback = config.Callback or function() end

    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -10, 0, 38)
    Button.BackgroundColor3 = Theme.White
    Button.BackgroundTransparency = 0.5
    Button.Text = "  " .. btnName
    Button.Font = Theme.Font
    Button.TextSize = 14
    Button.TextColor3 = Theme.TextDark
    Button.TextXAlignment = Enum.TextXAlignment.Left
    Button.Parent = parentPage

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 10)
    Corner.Parent = Button

    local Stroke = Instance.new("UIStroke")
    Stroke.Thickness = 1
    Stroke.Color = Theme.White
    Stroke.Transparency = 0.4
    Stroke.Parent = Button

    Button.MouseButton1Click:Connect(function()
        Animation:Press(Button)
        task.spawn(callback)
    end)

    return Button
end

function Modules:CreateToggle(parentPage, config, Theme, Animation)
    local toggleName = config.Name or "Toggle"
    local default = config.Default or false
    local callback = config.Callback or function() end
    local state = default

    local ToggleFrame = Instance.new("TextButton")
    ToggleFrame.Size = UDim2.new(1, -10, 0, 42)
    ToggleFrame.BackgroundColor3 = Theme.White
    ToggleFrame.BackgroundTransparency = 0.5
    ToggleFrame.Text = "  " .. toggleName
    ToggleFrame.Font = Theme.Font
    ToggleFrame.TextSize = 14
    ToggleFrame.TextColor3 = Theme.TextDark
    ToggleFrame.TextXAlignment = Enum.TextXAlignment.Left
    ToggleFrame.Parent = parentPage

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 10)
    Corner.Parent = ToggleFrame

    -- Cute sliding track container inside toggle frame
    local Track = Instance.new("Frame")
    Track.Size = UDim2.new(0, 38, 0, 20)
    Track.Position = UDim2.new(1, -48, 0.5, -10)
    Track.BackgroundColor3 = state and Theme.GradientStart or Color3.fromRGB(210, 205, 215)
    Track.Parent = ToggleFrame
    Instance.new("UICorner", Track).CornerRadius = UDim.new(1, 0)

    local Knob = Instance.new("Frame")
    Knob.Size = UDim2.new(0, 14, 0, 14)
    Knob.Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)
    Knob.BackgroundColor3 = Theme.White
    Knob.Parent = Track
    Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

    local function updateVisuals()
        Animation:Fade(Track, 0.2, {BackgroundColor3 = state and Theme.GradientStart or Color3.fromRGB(210, 205, 215)})
        Animation:Fade(Knob, 0.2, {Position = state and UDim2.new(1, -17, 0.5, -7) or UDim2.new(0, 3, 0.5, -7)})
    end

    ToggleFrame.MouseButton1Click:Connect(function()
        state = not state
        updateVisuals()
        task.spawn(callback, state)
    end)

    return ToggleFrame
end

return Modules