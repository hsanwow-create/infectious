local v_u_1 = script.Parent
v_u_1:WaitForChild("BodyAttach")
local v_u_2 = game:GetService("ReplicatedStorage")
local v3 = v_u_2:WaitForChild("Modules")
local _ = require(v3:WaitForChild("Marketplace")).Inventory
require(v3:WaitForChild("Utilities"))
local v_u_4 = require(v3:WaitForChild("CombatSystem"))
local v_u_5 = game.Players.LocalPlayer
repeat
    wait()
until v_u_5.Character
local v_u_6 = v_u_5.Character
local v_u_7 = v_u_6:WaitForChild("Humanoid")
local v_u_8 = nil
local v_u_9 = nil
local v_u_10 = nil
local v_u_11 = nil
local v_u_12 = math.random(1, 2)
local v_u_13 = 0
v_u_1.Equipped:Connect(function()
    -- upvalues: (copy) v_u_1, (copy) v_u_12, (ref) v_u_11, (ref) v_u_9, (copy) v_u_7, (ref) v_u_10, (ref) v_u_8, (copy) v_u_5, (copy) v_u_2, (copy) v_u_6
    if v_u_1:WaitForChild("Uses").Value > 0 then
        if v_u_12 == 1 then
            v_u_11 = nil
            local v14 = v_u_1:WaitForChild("RegularPack")
            v_u_9 = v_u_7.Animator:LoadAnimation(v14:WaitForChild("Hold"))
            v_u_10 = v_u_7.Animator:LoadAnimation(v14:WaitForChild("Swing"))
        elseif v_u_12 == 2 then
            local v15 = v_u_1:WaitForChild("CoolPack")
            v_u_11 = nil
            v_u_9 = v_u_7.Animator:LoadAnimation(v15:WaitForChild("Hold"))
            v_u_10 = v_u_7.Animator:LoadAnimation(v15:WaitForChild("Swing"))
        end
        v_u_8 = game.ReplicatedStorage.GUIs.DurabilityGui:Clone()
        v_u_8.Parent = v_u_5.PlayerGui
        v_u_8.Link.Value = v_u_1:WaitForChild("Uses")
        v_u_2.RemoteEvent.ConnectM6D:FireServer(v_u_1:WaitForChild("BodyAttach"))
        v_u_6:WaitForChild("Right Arm"):WaitForChild("HandleMotor6D").Part0 = v_u_6:WaitForChild("Right Arm")
        v_u_6:WaitForChild("Right Arm").HandleMotor6D.Part1 = v_u_1:WaitForChild("BodyAttach")
        if v_u_1.Parent:FindFirstChild("Humanoid") then
            v_u_9:Play()
        end
    end
end)
v_u_1.Unequipped:Connect(function()
    -- upvalues: (ref) v_u_8, (ref) v_u_9
    if v_u_8 then
        v_u_8:Destroy()
        v_u_8 = nil
    end
    game.ReplicatedStorage.RemoteEvent.DisconnectM6D:FireServer()
    if v_u_9 then
        v_u_9:Stop()
    end
end)
v_u_1.Activated:Connect(function()
    -- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_1, (ref) v_u_9, (ref) v_u_10, (ref) v_u_13, (ref) v_u_8
    if not v_u_4:isInCooldown(v_u_5, v_u_1) and v_u_4:canActivateHumanTool(v_u_5, v_u_1) then
        if v_u_1:WaitForChild("Uses").Value - 1 <= 0 and v_u_9 then
            v_u_9:Stop()
        end
        if v_u_9 then
            v_u_9:Stop()
        end
        if v_u_10 then
            v_u_10:Play()
        end
        v_u_1:WaitForChild("ActivateTick").Value = tick()
        local v_u_16 = v_u_1:WaitForChild("Cooldown").Value
        local v_u_17 = tick()
        v_u_13 = v_u_17
        coroutine.wrap(function()
            -- upvalues: (copy) v_u_16, (ref) v_u_13, (copy) v_u_17
            wait(v_u_16)
            if v_u_13 == v_u_17 then
                v_u_13 = 0
            end
        end)()
        v_u_4:startCooldown(v_u_5, v_u_1)
        if v_u_8 then
            v_u_8:WaitForChild("CoolDownFrame"):WaitForChild("Activated").Value = true
        end
        wait(0.28)
        v_u_1:WaitForChild("SwingEvent"):FireServer()
        wait(v_u_10.Length - 0.28)
        if v_u_1.Parent:FindFirstChild("Humanoid") and v_u_9 then
            v_u_9:Play()
        end
    end
end)
