local v_u_1 = game.Players.LocalPlayer
local v2 = script.Parent
local v_u_3 = v2.Parent
local v_u_4 = v2:WaitForChild("InfectEvent")
local v5 = game.ReplicatedStorage.RemoteEvent.ConvertFX
v_u_3:WaitForChild("Head")
local v6 = v_u_3:WaitForChild("Torso"):WaitForChild("Neck")
local v_u_7 = require(game.ReplicatedStorage.Modules.Utilities)
require(game.ReplicatedStorage.Modules.CombatSystem)
require(game.ReplicatedStorage.Modules.WalkSpeedUtil)
local _ = v6.C0
local _ = v6.C1
local v_u_8 = nil
game:GetService("ContextActionService")
local v_u_9 = game:GetService("UserInputService")
local v_u_10 = game:GetService("TweenService")
game:GetService("RunService")
local v_u_11 = v_u_3:WaitForChild("Stats")
local v_u_12 = v_u_3:WaitForChild("Humanoid")
local v_u_13 = v_u_12:WaitForChild("Animator"):LoadAnimation(v2:WaitForChild("Grab"))
local v_u_14 = require(game:GetService("ReplicatedStorage"):WaitForChild("Modules"):WaitForChild("RoleInfo"))
local v_u_15 = v_u_1.PlayerGui:WaitForChild("InfectGui")
function hasATool(p16) -- name: hasATool
    return p16.Character and p16.Character:FindFirstChildOfClass("Tool") and true or false
end
local v_u_17 = 0
local v_u_18 = OverlapParams.new()
v_u_18.FilterDescendantsInstances = {
    workspace.Blocks,
    workspace.Map,
    workspace.Particles,
    workspace.Sounds,
    workspace:FindFirstChild("Test"),
    workspace.Terrain,
    workspace.CurrentCamera,
    workspace.NPC,
    v_u_3
}
local function v_u_24() -- name: performGrab
    -- upvalues: (copy) v_u_13, (copy) v_u_12, (copy) v_u_4, (copy) v_u_1, (copy) v_u_18, (copy) v_u_7, (ref) v_u_17, (ref) v_u_8
    tick()
    v_u_13:Play()
    v_u_12:UnequipTools()
    coroutine.wrap(function()
        -- upvalues: (ref) v_u_13, (ref) v_u_4, (ref) v_u_1, (ref) v_u_18, (ref) v_u_7
        v_u_13.Stopped:Wait()
        v_u_4:FireServer("S")
        if v_u_1.Character:FindFirstChild("Torso") and v_u_1.Character.Torso:FindFirstChild("Part") then
            for _, v19 in workspace:GetPartsInPart(v_u_1.Character.Torso.Part, v_u_18) do
                local v20 = v19.Parent
                if v_u_7:partIsACharacter(v19) and (v_u_7:characterHasCharacterStats(v20) and (v20.Stats:FindFirstChild("Grabbed") and (v20.Stats.Grabbed.Value == false and (not v20.Stats:FindFirstChild("Immunity") and v20.Humanoid.Health > 0)))) then
                    local v21 = game.Players:GetPlayerFromCharacter(v20)
                    if not v21 or (v21.Team ~= game.Teams.Human or v20.Stats.Infected.Value ~= false) then
                        continue
                    end
                    local _ = v20.Humanoid
                    v_u_4:FireServer("Hit", v19)
                    return
                end
                if not (v_u_7:partIsACharacter(v19) and (v_u_7:characterHasCharacterStats(v20) and (v20.Stats:FindFirstChild("IsSmall") and v20.Stats.IsSmall.Value))) then
                    continue
                end
                v_u_4:FireServer("Hit", v19)
            end
        end
    end)()
    local v_u_22 = script:WaitForChild("Cooldown").Value
    local v_u_23 = tick()
    v_u_17 = v_u_23
    coroutine.wrap(function()
        -- upvalues: (copy) v_u_22, (ref) v_u_17, (copy) v_u_23
        wait(v_u_22)
        if v_u_17 == v_u_23 then
            v_u_17 = 0
        end
    end)()
    v_u_8.CoolDownFrame.Activated.Value = true
end
local function v_u_25() -- name: canProcessGrabInput
    -- upvalues: (copy) v_u_1, (ref) v_u_17, (copy) v_u_12, (copy) v_u_14, (copy) v_u_11
    return not hasATool(v_u_1) and (v_u_17 == 0 and (v_u_12.WalkSpeed >= v_u_14.Infected.GrabSpeed + 3 and (v_u_11.Downed.Value == false and (v_u_11.Ragdoll.Value == false and (v_u_11.Infected.Value == true and not (v_u_1.PlayerGui:FindFirstChild("EmoteWheelGui") and v_u_1.PlayerGui.EmoteWheelGui.Root.Wheel.Visible)))))) and true or false
end
local _ = Enum.ContextActionPriority.Low
local v_u_26 = nil
local v_u_27 = nil
function bind() -- name: bind
    -- upvalues: (ref) v_u_26, (copy) v_u_9, (copy) v_u_25, (copy) v_u_24, (ref) v_u_27
    v_u_26 = v_u_9.InputBegan:Connect(function(p28)
        -- upvalues: (ref) v_u_25, (ref) v_u_24
        if p28.UserInputState == Enum.UserInputState.Begin and (v_u_25() and (p28.UserInputType == Enum.UserInputType.MouseButton1 or p28.KeyCode == Enum.KeyCode.ButtonR2)) then
            v_u_24()
        end
    end)
    if v_u_9.TouchEnabled then
        v_u_27 = v_u_9.TouchTapInWorld:Connect(function(_, p29)
            -- upvalues: (ref) v_u_25, (ref) v_u_24
            if not p29 and v_u_25() then
                v_u_24()
            end
        end)
    end
end
function unbind() -- name: unbind
    -- upvalues: (ref) v_u_26, (ref) v_u_27
    if v_u_26 then
        v_u_26:Disconnect()
        v_u_26 = nil
    end
    if v_u_27 then
        v_u_27:Disconnect()
        v_u_27 = nil
    end
end
unbind()
if v_u_1.Team == game.Teams.Smiling then
    bind()
    v_u_8 = game.ReplicatedStorage.GUIs.DurabilityGui:Clone()
    v_u_8.MainFrame:Destroy()
    v_u_8.Parent = v_u_1.PlayerGui
    v_u_8.Link.Value = script:WaitForChild("Uses")
end
v_u_1:GetPropertyChangedSignal("Team"):Connect(function()
    -- upvalues: (copy) v_u_1, (ref) v_u_8
    if v_u_1.Team == game.Teams.Smiling then
        bind()
        v_u_8 = game.ReplicatedStorage.GUIs.DurabilityGui:Clone()
        v_u_8.MainFrame:Destroy()
        v_u_8.Parent = v_u_1.PlayerGui
        v_u_8.Link.Value = script:WaitForChild("Uses")
    elseif v_u_1.Team == game.Teams.Human then
        unbind()
        v_u_8.Parent = nil
    end
end)
v_u_12.Died:Connect(function()
    unbind()
end)
v_u_11:WaitForChild("Downed").Changed:Connect(function()
    -- upvalues: (copy) v_u_11, (copy) v_u_13
    if v_u_11.Downed.Value == true then
        v_u_13:Stop()
    end
end)
game.CollectionService:GetInstanceAddedSignal("CaptureWeld"):Connect(function(p30)
    -- upvalues: (copy) v_u_3
    if game.Players:GetPlayerFromCharacter(p30.Parent.Parent) then
        if p30:IsA("AlignPosition") and p30.Parent.Parent ~= v_u_3 then
            return
        end
        p30:IsA("AlignOrientation")
    end
end)
v5.OnClientEvent:Connect(function(p31)
    -- upvalues: (copy) v_u_10, (copy) v_u_15, (copy) v_u_11
    if p31 then
        script.Convert:Play()
        local v32 = v_u_10:Create(v_u_15.ImageLabel, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            ["ImageTransparency"] = 0
        })
        v32:Play()
        v32.Completed:Wait()
        if v_u_11.Infected.Value == true then
            v_u_10:Create(v_u_15.ImageLabel, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                ["ImageTransparency"] = 0.5
            }):Play()
            return
        end
    elseif not p31 then
        v_u_10:Create(v_u_15.ImageLabel, TweenInfo.new(3, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            ["ImageTransparency"] = 1
        }):Play()
    end
end)
local v_u_33 = Instance.new("Part")
v_u_33.Transparency = 1
v_u_33.Size = Vector3.new(1, 1, 0.5)
v_u_33.CanTouch = false
v_u_33.Name = "Clipbox"
v_u_33.CollisionGroup = "Players"
v_u_33.CanQuery = false
local v_u_34 = Instance.new("Part")
v_u_34.Transparency = 1
v_u_34.Size = Vector3.new(2, 2, 1)
v_u_34.CanTouch = false
v_u_34.Name = "Clipbox2"
v_u_34.CollisionGroup = "Ragdoll"
v_u_34.CanQuery = false
PhysicalProperties.new(0.0001, 0.3, 0.5)
local v_u_35 = true
local v_u_36 = nil
local v_u_37 = Instance.new("Highlight")
v_u_4.OnClientEvent:Connect(function(p38, p_u_39, ...)
    -- upvalues: (copy) v_u_7, (copy) v_u_3, (ref) v_u_35, (copy) v_u_1, (ref) v_u_36, (copy) v_u_4, (copy) v_u_12, (copy) v_u_33, (copy) v_u_34, (copy) v_u_37, (ref) v_u_17, (ref) v_u_8
    if p38 == "Catch" then
        local v40, v41 = ...
        if p_u_39 and (v_u_7:characterHasHRP(p_u_39) and v_u_7:characterHasHRP(v_u_3)) then
            local v_u_42 = v_u_3.HumanoidRootPart
            local v_u_43 = p_u_39.HumanoidRootPart
            v_u_35 = true
            local function v46()
                -- upvalues: (ref) v_u_1, (ref) v_u_7
                local v44 = v_u_1.Settings.GrabSound.Value
                local v45 = v_u_7:makeStat("Sound", {
                    ["SoundId"] = "rbxassetid://" .. tostring(v44)
                })
                game.SoundService:PlayLocalSound(v45)
                game.Debris:AddItem(v45, v45.TimeLength + 10)
            end
            local v47, _ = pcall(v46)
            if not v47 then
                warn(v47)
            end
            if v_u_36 then
                v_u_36:Disconnect()
                v_u_36 = nil
            end
            local v_u_48 = tick()
            v_u_36 = game["Run Service"].Stepped:Connect(function()
                -- upvalues: (ref) v_u_48, (ref) v_u_1, (ref) v_u_4, (copy) v_u_42
                if tick() - v_u_48 > 0.5 and (v_u_1.PlayerGui["Mobile/ConsoleShiftLock"].Activated.Value or game.UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter) then
                    v_u_48 = tick()
                    v_u_4:FireServer("orient_upd", v_u_42.Orientation.Y)
                end
            end)
            v_u_12:SetStateEnabled(Enum.HumanoidStateType.Climbing, false)
            local v_u_49 = v_u_7:stringtovec3(v40)
            local v_u_50 = v_u_7:stringtovec3(v41)
            v_u_43.Parent:GetDescendants()
            local v_u_51 = nil
            v_u_51 = game["Run Service"].RenderStepped:Connect(function()
                -- upvalues: (copy) p_u_39, (copy) v_u_42, (ref) v_u_35, (copy) v_u_43, (ref) v_u_12, (ref) v_u_1, (ref) v_u_7, (ref) v_u_3, (ref) v_u_51, (copy) v_u_49, (copy) v_u_50
                if p_u_39:FindFirstChild("Torso") then
                    p_u_39.Torso.CanCollide = false
                end
                if p_u_39:FindFirstChild("Head") then
                    p_u_39.Head.CanCollide = false
                end
                if v_u_42:FindFirstChild("CaptureAlignPosition") then
                    v_u_42.CaptureAlignPosition.Enabled = false
                end
                if not v_u_35 or (not v_u_42.Parent or (not v_u_43.Parent or (v_u_12.Health <= 0 or (not v_u_1 or (not v_u_7:playerHasCharacterStats(v_u_1) or (v_u_3.Stats.Downed.Value or v_u_3.Stats.Ragdoll.Value)))))) then
                    v_u_51:Disconnect()
                    v_u_51 = nil
                end
                if v_u_43.AssemblyMass < (1 / 0) then
                    v_u_43.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    local v52 = v_u_43
                    local v53 = v_u_42.CFrame * CFrame.new(v_u_49)
                    local v54 = CFrame.Angles
                    local v55 = v_u_50.X
                    local v56 = math.rad(v55)
                    local v57 = v_u_50.Y
                    local v58 = math.rad(v57)
                    local v59 = v_u_50.Z
                    v52.CFrame = v53 * v54(v56, v58, (math.rad(v59)))
                elseif v_u_43.AssemblyMass >= (1 / 0) or v_u_43.Anchored == true then
                    v_u_42.CFrame = v_u_43.CFrame * CFrame.new(v_u_49):Inverse()
                end
            end)
            return
        end
    elseif p38 == "Release" then
        v_u_12:SetStateEnabled(Enum.HumanoidStateType.Climbing, true)
        v_u_35 = false
        if v_u_36 then
            v_u_36:Disconnect()
            v_u_36 = nil
        end
        v_u_33.Parent = nil
        v_u_34.Parent = nil
        if p_u_39:FindFirstChild("Torso") then
            p_u_39.Torso.CanCollide = true
        end
        if p_u_39:FindFirstChild("Head") then
            p_u_39.Head.CanCollide = true
        end
        v_u_37.Parent = nil
        if v_u_3.HumanoidRootPart:FindFirstChild("CaptureAlignPosition") then
            v_u_3.HumanoidRootPart.CaptureAlignPosition.Enabled = true
            return
        end
    elseif p38 == "ForceCooldown" then
        local v_u_60 = script:WaitForChild("Cooldown").Value
        local v_u_61 = tick()
        v_u_17 = v_u_61
        coroutine.wrap(function()
            -- upvalues: (copy) v_u_60, (ref) v_u_17, (copy) v_u_61
            wait(v_u_60)
            if v_u_17 == v_u_61 then
                v_u_17 = 0
            end
        end)()
        v_u_8.CoolDownFrame.Activated.Value = true
    end
end)
