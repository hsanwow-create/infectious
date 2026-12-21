local v1 = script.Parent
local v2 = v1:WaitForChild("ImageLabel")
local v3 = game:GetService("TweenService"):Create(v2, TweenInfo.new(3, Enum.EasingStyle.Quad), {
    ["Position"] = UDim2.fromScale(0, 0)
})
v3:Play()
v3.Completed:Wait()
game.Debris:AddItem(v1, 2)
