local v_u_1 = script.Parent
v_u_1:WaitForChild("Handle")
local v_u_2 = require(game.ReplicatedStorage.Modules.CombatSystem)
local v_u_3 = game.Players.LocalPlayer
repeat
    wait()
until v_u_3.Character
local v4 = v_u_3.Character:WaitForChild("Humanoid")
local v_u_5 = nil
local v_u_6 = nil
local v_u_7 = nil
local v_u_8 = nil
local v9 = math.random(1, 1)
if v9 == 1 then
    v_u_6 = v4.Animator:LoadAnimation(v_u_1.RegularPack:WaitForChild("Hold"))
    v_u_7 = v4.Animator:LoadAnimation(v_u_1.RegularPack:WaitForChild("Swing"))
elseif v9 == 2 then
    v_u_8 = v4.Animator:LoadAnimation(v_u_1.CoolPack:WaitForChild("PreHold"))
    v_u_6 = v4.Animator:LoadAnimation(v_u_1.CoolPack:WaitForChild("Hold"))
    v_u_7 = v4.Animator:LoadAnimation(v_u_1.CoolPack:WaitForChild("Swing"))
end
local v_u_10 = 0
v_u_1.Equipped:Connect(function()
    -- upvalues: (copy) v_u_1, (ref) v_u_5, (copy) v_u_3, (ref) v_u_8, (ref) v_u_6
    if v_u_1:WaitForChild("Uses").Value > 0 then
        v_u_5 = game.ReplicatedStorage.GUIs.DurabilityGui:Clone()
        v_u_5.Parent = v_u_3.PlayerGui
        v_u_5.Link.Value = v_u_1.Uses
        if v_u_8 then
            v_u_8:Play()
            v_u_8.Stopped:Wait()
        end
        v_u_6:Play()
    end
end)
v_u_1.Unequipped:Connect(function()
    -- upvalues: (ref) v_u_5, (ref) v_u_6
    if v_u_5 then
        v_u_5:Destroy()
        v_u_5 = nil
    end
    v_u_6:Stop()
end)
v_u_1.Activated:Connect(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_1, (ref) v_u_6, (ref) v_u_7, (ref) v_u_10, (ref) v_u_5
    if not v_u_2:isInCooldown(v_u_3, v_u_1) and (v_u_2:canActivateHumanTool(v_u_3, v_u_1) and v_u_1.Uses.Value > 0) then
        if v_u_1.Uses.Value - 1 <= 0 then
            v_u_6:Stop()
        end
        v_u_7:Play()
        v_u_1:WaitForChild("ActivateTick").Value = tick()
        v_u_1.SwingEvent:FireServer()
        local v_u_11 = v_u_1.Cooldown.Value
        local v_u_12 = tick()
        v_u_10 = v_u_12
        coroutine.wrap(function()
            -- upvalues: (copy) v_u_11, (ref) v_u_10, (copy) v_u_12
            wait(v_u_11)
            if v_u_10 == v_u_12 then
                v_u_10 = 0
            end
        end)()
        v_u_2:startCooldown(v_u_3, v_u_1)
        if v_u_5 then
            v_u_5.CoolDownFrame.Activated.Value = true
        end
    end
end)
