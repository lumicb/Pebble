-- src/animation.lua
local TweenService = game:GetService("TweenService")
local Animation = {}

-- A cute, bouncy tween style for window openings and button presses
local bounceInfo = TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local smoothInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

function Animation:PopIn(instance)
    instance.Size = UDim2.new(0, 0, 0, 0)
    instance.Visible = true
    
    -- Pick your default target size or store it in an attribute
    local targetSize = instance:GetAttribute("TargetSize") or UDim2.new(0, 450, 0, 300)
    local tween = TweenService:Create(instance, bounceInfo, {Size = targetSize})
    tween:Play()
end

function Animation:Fade(instance, properties)
    local tween = TweenService:Create(instance, smoothInfo, properties)
    tween:Play()
    return tween
end

return Animation