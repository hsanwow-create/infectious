local v_u_1 = require(game.ReplicatedStorage.Modules.Utilities)
local v2 = game:GetService("StarterGui")
game.ReplicatedStorage:WaitForChild("BackpackClientCommand"):Fire(false)
v2:SetCoreGuiEnabled(Enum.CoreGuiType.Backpack, false)
v_u_1:toggleBackpack(true)
local v3 = script.Parent
local v_u_4 = v3:WaitForChild("Humanoid")
local v_u_5 = game.Players.LocalPlayer
local v6 = v_u_5:WaitForChild("Stats"):WaitForChild("LastInput")
local v7 = v3:WaitForChild("Stats")
v7:WaitForChild("Infected")
local v_u_8 = v7:WaitForChild("Ragdoll")
local v_u_9 = v7:WaitForChild("Downed")
function hasTool(p10, p11) -- name: hasTool
    local v12 = p10.Backpack:FindFirstChild(p11) and true or false
    return p10.Character and p10.Character:FindFirstChild(p11) and true or v12
end
v7.ChildAdded:Connect(function(p13)
    -- upvalues: (copy) v_u_1
    if p13.Name == "PepperSprayTag" then
        v_u_1:toggleBackpack(false)
    end
end)
v7.ChildRemoved:Connect(function(p14)
    -- upvalues: (copy) v_u_1, (copy) v_u_8, (copy) v_u_9
    if p14.Name == "PepperSprayTag" then
        local v15 = v_u_1
        local v16 = not v_u_8.Value
        if v16 then
            v16 = not v_u_9.Value
        end
        v15:toggleBackpack(v16)
    end
end)
local v_u_17 = v_u_8.Changed:Connect(function()
    -- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_8
    if v_u_5.Team == game.Teams.Smiling then
        if v_u_5.Team == game.Teams.Smiling then
            v_u_1:toggleBackpack(true)
        end
    else
        v_u_1:toggleBackpack(not v_u_8.Value)
    end
end)
local v_u_18 = v_u_9.Changed:Connect(function()
    -- upvalues: (copy) v_u_9, (copy) v_u_5, (copy) v_u_1, (copy) v_u_4
    if v_u_9.Value == true and v_u_5.Team == game.Teams.Human then
        if not v_u_1:canEscapeGrab(v_u_5) then
            v_u_4:UnequipTools()
            v_u_1:toggleBackpack(false)
            return
        end
    elseif v_u_9.Value == false then
        if v_u_5.Team == game.Teams.Human then
            v_u_4:UnequipTools()
        end
        v_u_1:toggleBackpack(true)
    end
end)
v6.Changed:Connect(function()
    -- upvalues: (copy) v_u_1
    v_u_1:toggleBackpack(v_u_1.backpack_enabled)
end)
local v_u_19 = nil
v_u_19 = v_u_4.Died:Connect(function()
    -- upvalues: (ref) v_u_19, (copy) v_u_17, (copy) v_u_18
    if v_u_19 then
        v_u_19:Disconnect()
        v_u_19 = nil
    end
    if v_u_17 then
        v_u_17:Disconnect()
        v_u_19 = nil
    end
    if v_u_18 then
        v_u_18:Disconnect()
        v_u_19 = nil
    end
end)
