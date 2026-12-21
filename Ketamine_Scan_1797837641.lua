local v_u_1 = script.Parent
v_u_1:WaitForChild("BodyAttach")
local v_u_2 = require(game.ReplicatedStorage.Modules.CombatSystem)
local v_u_3 = game.Players.LocalPlayer
repeat
    wait()
until v_u_3.Character
local v_u_4 = v_u_3.Character
local v5 = v_u_4:WaitForChild("Humanoid")
local v_u_6 = nil
local v_u_7 = nil
local v_u_8 = nil
local v_u_9 = nil
local v10 = math.random(1, 1)
local v11 = v_u_1:WaitForChild("RegularPack")
local v12 = v_u_1:WaitForChild("CoolPack")
if v10 == 1 then
    v_u_7 = v5.Animator:LoadAnimation(v11:WaitForChild("Hold"))
    Walk = v5.Animator:LoadAnimation(v11:WaitForChild("Walk"))
    v_u_8 = v5.Animator:LoadAnimation(v11:WaitForChild("Swing"))
    Swing2 = v5.Animator:LoadAnimation(v11:WaitForChild("Swing2"))
    Swing3 = v5.Animator:LoadAnimation(v11:WaitForChild("Swing3"))
elseif v10 == 2 then
    v_u_9 = v5.Animator:LoadAnimation(v12:WaitForChild("PreHold"))
    v_u_7 = v5.Animator:LoadAnimation(v12:WaitForChild("Hold"))
    v_u_8 = v5.Animator:LoadAnimation(v12:WaitForChild("Swing"))
end
local v_u_13 = 0
v_u_1.Equipped:Connect(function()
    -- upvalues: (copy) v_u_1, (ref) v_u_6, (copy) v_u_3, (copy) v_u_4, (ref) v_u_9, (ref) v_u_7
    if v_u_1:WaitForChild("Uses").Value > 0 then
        v_u_6 = game.ReplicatedStorage.GUIs.DurabilityGui:Clone()
        v_u_6.Parent = v_u_3.PlayerGui
        v_u_6.Link.Value = v_u_1:WaitForChild("Uses")
        local v14 = game.ReplicatedStorage.RemoteEvent.ConnectM6D
        local v15 = v_u_1:WaitForChild("BodyAttach")
        local v16 = CFrame.new
        v14:FireServer(v15, (tostring(v16(-0.2, 0.1, -0.3))))
        v_u_4:WaitForChild("Right Arm").HandleMotor6D.Part0 = v_u_4:WaitForChild("Right Arm")
        v_u_4:WaitForChild("Right Arm").HandleMotor6D.Part1 = v_u_1:WaitForChild("BodyAttach")
        if v_u_9 then
            v_u_9:Play()
            v_u_9.Stopped:Wait()
        end
        v_u_7:Play()
    end
end)
v_u_1.Unequipped:Connect(function()
    -- upvalues: (ref) v_u_6, (ref) v_u_7
    if v_u_6 then
        v_u_6:Destroy()
        v_u_6 = nil
    end
    game.ReplicatedStorage.RemoteEvent.DisconnectM6D:FireServer()
    v_u_7:Stop()
    Walk:Stop()
end)
local v_u_17 = tick()
local v_u_18 = v_u_8
v_u_1.Activated:Connect(function()
    -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_1, (ref) v_u_7, (ref) v_u_17, (ref) v_u_18, (ref) v_u_8, (ref) v_u_13, (ref) v_u_6
    if not v_u_2:isInCooldown(v_u_3, v_u_1) and v_u_2:canActivateHumanTool(v_u_3, v_u_1) then
        if v_u_1:WaitForChild("Uses").Value - 1 <= 0 then
            v_u_7:Stop()
        end
        if tick() - v_u_17 <= 0.6 then
            if v_u_18 == v_u_8 then
                v_u_18 = Swing2
            elseif v_u_18 == Swing2 then
                v_u_18 = Swing3
            elseif v_u_18 == Swing3 then
                v_u_18 = v_u_8
            end
        else
            v_u_18 = v_u_8
        end
        v_u_18:Play()
        local v_u_19 = nil
        v_u_19 = v_u_18.KeyframeReached:Connect(function(p20)
            -- upvalues: (ref) v_u_19, (ref) v_u_17
            if v_u_19 then
                v_u_19:Disconnect()
                v_u_19 = nil
            end
            if p20 == "Combo" then
                v_u_17 = tick()
            end
        end)
        v_u_17 = tick()
        v_u_1:WaitForChild("ActivateTick").Value = tick()
        v_u_1:WaitForChild("SwingEvent"):FireServer()
        local v_u_21 = v_u_1:WaitForChild("Cooldown").Value
        local v_u_22 = tick()
        v_u_13 = v_u_22
        coroutine.wrap(function()
            -- upvalues: (copy) v_u_21, (ref) v_u_13, (copy) v_u_22
            wait(v_u_21)
            if v_u_13 == v_u_22 then
                v_u_13 = 0
            end
        end)()
        v_u_2:startCooldown(v_u_3, v_u_1)
        if v_u_6 then
            v_u_6.CoolDownFrame.Activated.Value = true
        end
        v_u_7:Play()
    end
end)
