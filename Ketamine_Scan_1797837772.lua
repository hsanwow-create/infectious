local v1 = script.Parent.Parent
local v_u_2 = v1:WaitForChild("Humanoid")
local v_u_3 = game.Players.LocalPlayer
local v4 = v1:WaitForChild("Stats")
v4:WaitForChild("Ragdoll")
local v_u_5 = v4:WaitForChild("Downed")
require(game.ReplicatedStorage.Modules.ShiftLock)
local v_u_6 = v_u_2:WaitForChild("Animator"):LoadAnimation(game.ReplicatedStorage:WaitForChild("Animations"):WaitForChild("Dizzy"))
local v_u_7 = game:GetService("StarterGui")
local v_u_8 = game:GetService("RunService")
local function v_u_13(p9, ...) -- name: coreCall
    -- upvalues: (copy) v_u_7, (copy) v_u_8
    local v10 = {}
    for _ = 1, 15 do
        v10 = {}
        local v11 = v_u_7[p9]
        local v12 = v_u_7
        __set_list(v10, 1, {pcall(v11, v12, ...)})
        if v10[1] then
            break
        end
        v_u_8.Stepped:Wait()
    end
    return unpack(v10)
end
local v_u_14 = Instance.new("BindableEvent")
v_u_14.Event:Connect(function()
    -- upvalues: (copy) v_u_2
    game.ReplicatedStorage.RemoteEvent.ResetEvent:FireServer()
    v_u_2.Health = 0
end)
local v_u_15 = false
v_u_5.Changed:Connect(function()
    -- upvalues: (copy) v_u_5, (ref) v_u_13, (copy) v_u_2, (copy) v_u_3, (copy) v_u_6, (ref) v_u_15, (copy) v_u_14
    if v_u_5.Value == true then
        local v16 = v_u_13
        assert(v16("SetCore", "ResetButtonCallback", false))
        if v_u_2.Health > 0 and v_u_3.Team == game.Teams.Smiling then
            v_u_6:Play()
        end
        if v_u_3.Stats.LastInput.Value == "Computer" and v_u_3.Team == game.Teams.Human then
            v_u_15 = true
            return
        end
    elseif v_u_5.Value == false then
        local v17 = v_u_13
        local v18 = v_u_14
        assert(v17("SetCore", "ResetButtonCallback", v18))
        if v_u_3.Stats.LastInput.Value == "Computer" and v_u_15 then
            v_u_15 = false
        end
        if v_u_2.Health > 0 then
            v_u_6:Stop()
        end
    end
end)
local v19 = v_u_13
assert(v19("SetCore", "ResetButtonCallback", v_u_14))
v_u_2.Died:Connect(function()
    -- upvalues: (copy) v_u_3, (ref) v_u_15, (copy) v_u_6
    if v_u_3.Stats.LastInput.Value == "Computer" and v_u_15 then
        v_u_15 = false
    end
    if v_u_6 then
        v_u_6:Stop()
    end
end)
