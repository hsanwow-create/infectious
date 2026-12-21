game:GetService("Players")
local _ = game.Players.LocalPlayer
game:GetService("RunService")
game:GetService("CollectionService")
game:GetService("ReplicatedStorage")
local v1 = script.Parent:WaitForChild("Humanoid"):WaitForChild("Animator")
local v2 = game.ReplicatedStorage.RemoteEvent.AnimationEvent
local v_u_3 = {}
for _, v4 in pairs(game.ReplicatedStorage.Animations:GetChildren()) do
    if not v4:IsA("Animation") then
        continue
    end
    v_u_3[v4.Name] = v1:LoadAnimation(v4)
end
v2.OnClientEvent:Connect(function(p5, p6)
    -- upvalues: (copy) v_u_3
    if v_u_3[p5] then
        if p6 == "Play" then
            v_u_3[p5]:Play()
            return
        end
        if p6 == "Stop" then
            v_u_3[p5]:Stop()
        end
    end
end)
