local v_u_1 = script.Parent
v_u_1:WaitForChild("BodyAttach")
local v_u_2 = game:GetService("ReplicatedStorage")
local v3 = v_u_2:WaitForChild("Modules")
local v_u_4 = require(v3:WaitForChild("Marketplace")).Inventory
local v_u_5 = require(v3:WaitForChild("Utilities"))
local v_u_6 = require(game.ReplicatedStorage.Modules.CombatSystem)
local v_u_7 = game.Players.LocalPlayer
repeat
    wait()
until v_u_7.Character
local v_u_8 = v_u_7.Character
local v_u_9 = v_u_8:WaitForChild("Humanoid")
local v_u_10 = nil
local v_u_11 = nil
local v_u_12 = nil
local v_u_13 = nil
local v_u_14 = math.random(1, 2)
local v_u_15 = 0
v_u_1.Equipped:Connect(function()
    -- upvalues: (copy) v_u_1, (copy) v_u_7, (copy) v_u_4, (copy) v_u_5, (ref) v_u_11, (ref) v_u_13, (ref) v_u_12, (copy) v_u_14, (copy) v_u_9, (ref) v_u_10, (copy) v_u_2, (copy) v_u_8
    if v_u_1:WaitForChild("Uses").Value > 0 then
        local v16 = v_u_7:WaitForChild("Marketplace"):WaitForChild("Animations"):WaitForChild("Human Animations"):WaitForChild("Bat Animations"):WaitForChild("Equipped")
        if v16.Value == "Default" then
            if v16.Value == "Default" then
                if v_u_14 == 1 then
                    v_u_13 = nil
                    local v17 = v_u_1:WaitForChild("RegularPack")
                    v_u_11 = v_u_9.Animator:LoadAnimation(v17:WaitForChild("Hold"))
                    v_u_12 = v_u_9.Animator:LoadAnimation(v17:WaitForChild("Swing"))
                elseif v_u_14 == 2 then
                    local v18 = v_u_1:WaitForChild("CoolPack")
                    v_u_13 = v_u_9.Animator:LoadAnimation(v18:WaitForChild("PreHold"))
                    v_u_11 = v_u_9.Animator:LoadAnimation(v18:WaitForChild("Hold"))
                    v_u_12 = v_u_9.Animator:LoadAnimation(v18:WaitForChild("Swing"))
                end
            end
        else
            local v19 = v_u_4.Animations["Human Animations"]["Bat Animations"]
            local v20 = nil
            for _, v21 in pairs(v19) do
                if v21.Name ~= v16.Value then
                    continue
                end
                v20 = v21
            end
            if v20 then
                if v20.Hold then
                    local v22 = v_u_5:makeStat("Animation", {
                        ["AnimationId"] = v20.Hold
                    })
                    v_u_11 = v_u_7.Character:WaitForChild("Humanoid"):WaitForChild("Animator"):LoadAnimation(v22)
                    v22:Destroy()
                end
                if v20.PreHold then
                    local v23 = v_u_5:makeStat("Animation", {
                        ["AnimationId"] = v20.PreHold
                    })
                    v_u_13 = nil
                    v_u_13 = v_u_7.Character.Humanoid.Animator:LoadAnimation(v23)
                    v23:Destroy()
                end
                if v20.Swing then
                    local v24 = v_u_5:makeStat("Animation", {
                        ["AnimationId"] = v20.Swing
                    })
                    v_u_12 = v_u_7.Character.Humanoid.Animator:LoadAnimation(v24)
                    v24:Destroy()
                end
            end
        end
        v_u_10 = game.ReplicatedStorage.GUIs.DurabilityGui:Clone()
        v_u_10.Parent = v_u_7.PlayerGui
        v_u_10.Link.Value = v_u_1:WaitForChild("Uses")
        v_u_2.RemoteEvent.ConnectM6D:FireServer(v_u_1:WaitForChild("BodyAttach"))
        v_u_8:WaitForChild("Right Arm"):WaitForChild("HandleMotor6D").Part0 = v_u_8:WaitForChild("Right Arm")
        v_u_8:WaitForChild("Right Arm").HandleMotor6D.Part1 = v_u_1:WaitForChild("BodyAttach")
        if v_u_13 and v_u_1.Parent:FindFirstChild("Humanoid") then
            v_u_13:Play()
            v_u_13.Stopped:Wait()
        end
        if v_u_1.Parent:FindFirstChild("Humanoid") then
            v_u_11:Play()
        end
    end
end)
v_u_1.Unequipped:Connect(function()
    -- upvalues: (ref) v_u_10, (ref) v_u_11, (ref) v_u_13
    if v_u_10 then
        v_u_10:Destroy()
        v_u_10 = nil
    end
    game.ReplicatedStorage.RemoteEvent.DisconnectM6D:FireServer()
    if v_u_11 then
        v_u_11:Stop()
    end
    if v_u_13 then
        v_u_13:Stop()
    end
end)
v_u_1.Activated:Connect(function()
    -- upvalues: (copy) v_u_6, (copy) v_u_7, (copy) v_u_1, (ref) v_u_11, (ref) v_u_12, (ref) v_u_15, (ref) v_u_10
    if not v_u_6:isInCooldown(v_u_7, v_u_1) and v_u_6:canActivateHumanTool(v_u_7, v_u_1) then
        if v_u_1:WaitForChild("Uses").Value - 1 <= 0 and v_u_11 then
            v_u_11:Stop()
        end
        if v_u_12 then
            v_u_12:Play()
        end
        v_u_1:WaitForChild("ActivateTick").Value = tick()
        v_u_1:WaitForChild("SwingEvent"):FireServer()
        local v_u_25 = v_u_1:WaitForChild("Cooldown").Value
        local v_u_26 = tick()
        v_u_15 = v_u_26
        coroutine.wrap(function()
            -- upvalues: (copy) v_u_25, (ref) v_u_15, (copy) v_u_26
            wait(v_u_25)
            if v_u_15 == v_u_26 then
                v_u_15 = 0
            end
        end)()
        if v_u_11 then
            v_u_11:Play()
        end
        v_u_6:startCooldown(v_u_7, v_u_1)
        if v_u_10 then
            v_u_10:WaitForChild("CoolDownFrame"):WaitForChild("Activated").Value = true
        end
    end
end)
