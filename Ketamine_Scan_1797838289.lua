local v1 = script.Parent
local v2 = v1:WaitForChild("DataStoreFrame")
local v3 = game.TweenService:Create(v2, TweenInfo.new(1), {
    ["Position"] = UDim2.fromScale(1, 1)
})
v3:Play()
wait(5)
local v4 = game.TweenService:Create(v2, TweenInfo.new(1), {
    ["Position"] = UDim2.fromScale(1 + v2.Size.X.Scale, 1)
})
v4:Play()
v4.Completed:Wait()
v3:Destroy()
v4:Destroy()
v1:Destroy()
