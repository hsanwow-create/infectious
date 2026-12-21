local v_u_1 = {}
local v_u_2 = script:WaitForChild("Dizzy")
local v_u_3 = game.ReplicatedStorage.Configuration
script:WaitForChild("Tool_Out_Default")
function v_u_1.ToolOutSetting(_, _, _) -- name: ToolOutSetting end
function v_u_1.setCooldownTickOnTool(_, p4, p5) -- name: setCooldownTickOnTool
    if p4:FindFirstChild("ActivateTick") then
        p4.ActivateTick.Value = p5
    end
end
function v_u_1.isWithinAntihackRange(_, p6, p7, p8) -- name: isWithinAntihackRange
    return (p6 - p7).Magnitude < (p8 or 30)
end
function v_u_1.canDamage(_, p9, p10) -- name: canDamage
    -- upvalues: (copy) v_u_3
    game.Players:GetPlayerFromCharacter(p9)
    local v11 = game.Players:GetPlayerFromCharacter(p10)
    local v12 = p10:FindFirstChild("Humanoid")
    if v12 and v12.MaxHealth == 0 then
        return false
    elseif p9 and (p9:FindFirstChild("IceBlock") and p9.IceBlock.Anchored) then
        return false
    elseif p10 and p10:FindFirstChildWhichIsA("ForceField") then
        return false
    else
        return (v11 and (v_u_3.FFA.Value or v_u_3.FFA.Value == false and v11.Team == game.Teams.Smiling) or not v11) and v12.Health > 0 and true or false
    end
end
function v_u_1.indicateDamage(_, p13, p14, p15) -- name: indicateDamage
    if p14 then
        local v16 = p14:GetPivot().Position
        if p15 and (p15:FindFirstChild("Settings") and (p15.Settings:FindFirstChild("DamageIndicators") and p15.Settings.DamageIndicators.Value)) then
            game.ReplicatedStorage.RemoteEvent.DamageIndication:FireClient(p15, p13, v16.X, v16.Y, v16.Z)
        end
        if game.Players:GetPlayerFromCharacter(p14) then
            local v17 = game.Players:GetPlayerFromCharacter(p14)
            if v17:FindFirstChild("Settings") and (v17.Settings:FindFirstChild("DamageIndicators") and v17.Settings.DamageIndicators.Value) then
                game.ReplicatedStorage.RemoteEvent.DamageIndication:FireClient(v17, p13, v16.X, v16.Y, v16.Z)
            end
        end
    end
end
function v_u_1.TakeDamage(_, p18, p19, p20) -- name: TakeDamage
    -- upvalues: (copy) v_u_1
    local v21 = p19.Parent
    if v21 and (v21:FindFirstChild("IceBlock") and v21.IceBlock.Anchored) then
        p18 = p18 * 0.5
    end
    v_u_1:indicateDamage(p18, v21, p20)
    p19:TakeDamage(p18)
end
function v_u_1.Push(_, p22, p23, p24) -- name: Push
    if p22 and (p23 and p22:FindFirstChild("HumanoidRootPart")) then
        local v25 = p22.HumanoidRootPart
        if not v25:FindFirstChildWhichIsA("BodyVelocity") then
            local v26 = Instance.new("BodyVelocity")
            v26.Velocity = p23
            v26.Parent = v25
            game.Debris:AddItem(v26, p24 or 0.1)
        end
    end
end
function v_u_1.canActivateHumanTool(_, p27, _) -- name: canActivateHumanTool
    return p27.Character and (p27.Character:FindFirstChild("Stats") and (p27.Character.Stats:FindFirstChild("Infected") and p27.Character.Stats.Infected.Value == false)) and true or false
end
local v_u_28 = {}
function v_u_1.isInCooldown(_, p29, p30) -- name: isInCooldown
    local v31 = p30.ActivateTick
    local v32 = p30.Cooldown
    local v33 = p29.Character:FindFirstChild("Stats")
    local v34, v35
    if v33 then
        v34 = v33:FindFirstChild("ActivateTick")
        v35 = v33:FindFirstChild("Cooldown")
    else
        v34 = nil
        v35 = nil
    end
    return game.ReplicatedStorage.Configuration.GlobalCooldowns.Value == true and tick() - v34.Value < v35.Value and true or tick() - v31.Value < v32.Value
end
function v_u_1.startCooldown(_, p36, p37) -- name: startCooldown
    -- upvalues: (copy) v_u_28
    if game.ReplicatedStorage.Configuration.GlobalCooldowns.Value == true and v_u_28[p37.Name] then
        p36.Character.Stats.Cooldown.Value = p37.Cooldown.Value
        p36.Character.Stats.ActivateTick.Value = tick()
    end
    p37.ActivateTick.Value = tick()
end
function v_u_1.isGiant(_, p38) -- name: isGiant
    return p38 and (p38:FindFirstChild("Humanoid") and (p38.Humanoid.Torso and p38.Humanoid.Torso.Size.Magnitude > 3)) and true or false
end
function v_u_1.escapeGrab(_, _, p39) -- name: escapeGrab
    if p39:FindFirstChild("CaptureWeld") then
        local v40 = p39.CaptureWeld
        if v40.Part1 and (v40.Part0 and v40.Part1.Parent:FindFirstChild("Humanoid")) then
            v40:Destroy()
        end
    end
    if p39:FindFirstChild("CaptureAlignPosition") then
        local v41 = p39.CaptureAlignPosition
        if v41.Attachment0 and (v41.Attachment1 and (v41.Attachment1.Parent and (v41.Attachment1.Parent.Parent and v41.Attachment1.Parent.Parent:FindFirstChild("Humanoid")))) then
            v41:Destroy()
        end
    end
    if p39:FindFirstChild("CaptureAlignOrientation") then
        local v42 = p39.CaptureAlignOrientation
        if v42.Attachment0 and (v42.Attachment1 and (v42.Attachment1.Parent and (v42.Attachment1.Parent.Parent and v42.Attachment1.Parent.Parent:FindFirstChild("Humanoid")))) then
            v42:Destroy()
        end
    end
end
function v_u_1.getHolder(_, p43) -- name: getHolder
    if p43 and (p43:FindFirstChild("HumanoidRootPart") and (p43.HumanoidRootPart:FindFirstChild("CaptureAlignPosition") and (p43.HumanoidRootPart.CaptureAlignPosition.Attachment0 ~= nil and (p43.HumanoidRootPart.CaptureAlignPosition.Attachment0.Parent ~= nil and p43.HumanoidRootPart.CaptureAlignPosition.Attachment0.Parent.Parent ~= nil)))) then
        return p43.HumanoidRootPart.CaptureAlignPosition.Attachment0.Parent.Parent
    end
end
function v_u_1.createBulletTrail(_, p44, p45) -- name: createBulletTrail
    local v46 = (p45 - (p44:IsA("Attachment") and p44.WorldPosition or p44.Position)).Magnitude / 1500
    local v47 = script.Bullet:Clone()
    v47.CFrame = p44:IsA("Attachment") and p44.WorldCFrame or p44.CFrame
    v47.Parent = workspace.Particles
    game.TweenService:Create(v47.Attachment1, TweenInfo.new(v46, Enum.EasingStyle.Linear), {
        ["WorldPosition"] = p45
    }):Play()
    game.Debris:AddItem(v47, v46)
end
local v_u_48 = {}
function v_u_1.RewardHandler(_, p49, p50) -- name: RewardHandler
    -- upvalues: (copy) v_u_48
    local v51 = p49.Player
    local _ = p49.TargetCharacter
    local v52 = p49.ToolName
    local v53 = p50.Exp or 0
    local v54 = p50.SmileCoins or 0
    local v55 = p50.Record or false
    if v51 and v51:FindFirstChild("Stats") then
        require(game.ServerScriptService:WaitForChild("Modules"):WaitForChild("GiveMoney")):Transaction(v51, v54, "SmileCoins", "Combat", "Damage" .. (v52 or "NoTool"), v55)
        local v56 = v51.Stats.Exp
        v56.Value = v56.Value + v53
    end
    if not v_u_48[v51.UserId] then
        v_u_48[v51.UserId] = {}
    end
    if not v55 and v52 then
        v_u_48[v51.UserId][v52] = (v_u_48[v51.UserId][v52] or 0) + v54
    end
end
function v_u_1.DamageAnalytics(_, p57, p58, p59, p60) -- name: DamageAnalytics
    if typeof(p60) == "Instance" and p60:IsA("ValueBase") then
        p60 = p60.Value
    end
    if p57 and (p57:FindFirstChild("Stats") and (p58 and p58.Health - p60 <= 0)) then
        p57.Stats.DeathCause.Value = "Weapon:" .. p59:gsub(" ", "")
    end
end
function v_u_1.getMapWeapons(_, p61) -- name: getMapWeapons
    if p61.Stats.MapWeapons.Value then
        return game.HttpService:JSONDecode(p61.Stats.MapWeapons.Value)
    end
end
function v_u_1.setMapWeapons(_, p62, p63, p64) -- name: setMapWeapons
    if p62.Stats.MapWeapons.Value then
        local v65 = game.HttpService:JSONDecode(p62.Stats.MapWeapons.Value)
        v65[p63] = p64
        p62.Stats.MapWeapons.Value = game.HttpService:JSONEncode(v65)
        return v65
    end
end
local v_u_66 = {}
game.Players.PlayerRemoving:Connect(function(p67)
    -- upvalues: (copy) v_u_66, (copy) v_u_48
    v_u_66[p67.UserId] = nil
    if v_u_48[p67.UserId] and game["Run Service"]:IsServer() then
        local v68 = require(game.ServerScriptService:WaitForChild("Modules"):WaitForChild("GiveMoney"))
        for v69, v70 in pairs(v_u_48[p67.UserId]) do
            v68:Transaction(p67, v70 or 0, "SmileCoins", "Combat", "Damage" .. v69, true)
        end
    end
    v_u_48[p67.UserId] = nil
end)
local v_u_71 = game.ReplicatedStorage:WaitForChild("Configuration"):WaitForChild("UnStunCooldown")
v_u_1.STUN_RESISTANCE_AFTER_RAGDOLL_COOLDOWN = 0.75
function v_u_1.StunCycle(_, p72, p73, p74, p_u_75) -- name: StunCycle
    -- upvalues: (copy) v_u_66, (copy) v_u_71, (copy) v_u_2
    if p73 then
        local v_u_76 = p74 or "Downed"
        local v77 = p73:FindFirstChild("Humanoid")
        local v_u_78 = p73:FindFirstChild("Stats")
        local v_u_79
        if v_u_78 then
            v_u_79 = v_u_78:FindFirstChild("StunTimeMultiplier")
        else
            v_u_79 = v_u_78
        end
        local v_u_80 = game.Players:GetPlayerFromCharacter(p73)
        local v_u_81 = nil
        local v_u_82 = nil
        if v77 then
            if p73 and p73:FindFirstChild("SlimeProtection") then
                p73.SlimeProtection:Destroy()
            else
                if v_u_78 and v77.Health > 0 then
                    if v_u_80 and not v_u_66[v_u_80.UserId] then
                        v_u_66[v_u_80.UserId] = 0
                    end
                    if v77.Parent.Stats[v_u_76].Value == true or v_u_80 and (v_u_76 ~= "Ragdoll" and tick() - v_u_66[v_u_80.UserId] < v_u_71.Value) then
                        return
                    end
                    if p_u_75 >= 2 or p_u_75 == game.ServerStorage.Tools.Weapons["Packed Ice"].Stun.Value and v_u_79 then
                        task.defer(function()
                            -- upvalues: (copy) v_u_79
                            if v_u_79 then
                                v_u_79.Value = 0.5
                                v_u_79:SetAttribute("BigStunResistance", tick() + 3)
                            end
                        end)
                    end
                    v77.Parent.Stats[v_u_76].Value = true
                else
                    v77.WalkSpeed = 0
                    if v77.Health > 0 and (v77:FindFirstChild("Animator") and v_u_76 ~= "Ragdoll") then
                        v_u_81 = v77.Animator:LoadAnimation(v_u_2)
                        v_u_81:Play()
                    end
                end
                local function v_u_83() -- name: unStun
                    -- upvalues: (copy) v_u_80, (ref) v_u_66, (copy) v_u_78, (copy) v_u_76, (ref) v_u_81, (ref) v_u_82
                    if v_u_80 then
                        v_u_66[v_u_80.UserId] = tick()
                    end
                    if v_u_78 and v_u_78:FindFirstChild(v_u_76) then
                        v_u_78[v_u_76].Value = false
                    elseif v_u_81 then
                        v_u_81:Stop()
                    end
                    if v_u_82 then
                        v_u_82:Disconnect()
                        v_u_82 = nil
                    end
                end
                if p72 then
                    v_u_82 = p72.CharacterRemoving:Connect(v_u_83)
                end
                coroutine.wrap(function()
                    -- upvalues: (copy) v_u_79, (copy) p_u_75, (copy) v_u_83, (ref) v_u_82
                    wait(v_u_79 == nil and 1.5 or (p_u_75 * v_u_79.Value or 1.5))
                    v_u_83()
                    if v_u_79 and (v_u_79.Parent and (v_u_79:GetAttribute("BigStunResistance") ~= nil and v_u_79:GetAttribute("BigStunResistance") > tick())) then
                        task.delay(3, function()
                            -- upvalues: (ref) v_u_79
                            if v_u_79.Parent and v_u_79:GetAttribute("BigStunResistance") <= tick() then
                                v_u_79.Value = 1
                            end
                        end)
                    end
                    if v_u_82 then
                        v_u_82:Disconnect()
                        v_u_82 = nil
                    end
                end)()
            end
        else
            return
        end
    else
        return
    end
end
function v_u_1.EnableMobileAim(_, _) -- name: EnableMobileAim end
function v_u_1.DisableMobileAim(_, _) -- name: DisableMobileAim end
function v_u_1.GetMobileAim(_, p84) -- name: GetMobileAim
    local v85 = nil
    if p84:FindFirstChild("PlayerGui") and p84.PlayerGui:FindFirstChild("CustomMouseIcon") then
        local v86 = p84.PlayerGui:FindFirstChild("CustomMouseIcon")
        local v87 = workspace.CurrentCamera:ScreenPointToRay(v86.ImageLabel.AbsolutePosition.X + v86.ImageLabel.AbsoluteSize.X / 2, v86.ImageLabel.AbsolutePosition.Y + v86.ImageLabel.AbsoluteSize.Y / 2)
        local v88 = Ray.new(v87.Origin, v87.Direction * 500)
        local _, v89 = workspace:FindPartOnRayWithIgnoreList(v88, { p84.Character })
        if v89 then
            v85 = CFrame.new(v89)
        end
    end
    return v85
end
function v_u_1.startFlammableService(_, p_u_90, p_u_91) -- name: startFlammableService
    local v_u_92 = nil
    local function v_u_94() -- name: setupFire
        -- upvalues: (ref) p_u_91, (ref) v_u_92, (ref) p_u_90, (copy) v_u_94
        if p_u_91.Parent then
            if p_u_91.Value > 0 then
                if v_u_92 then
                    v_u_92:Disconnect()
                    v_u_92 = nil
                end
                game.CollectionService:AddTag(p_u_90.HumanoidRootPart, "OnFire")
                task.wait(1)
                if p_u_91 then
                    local v93 = p_u_91
                    v93.Value = v93.Value - 1
                end
                if p_u_90.Parent and (p_u_91.Value > 0 and p_u_91) then
                    continue
                end
                if p_u_90.Parent then
                    if not v_u_92 then
                        v_u_92 = p_u_91.Changed:Connect(v_u_94)
                    end
                    game.CollectionService:RemoveTag(p_u_90.HumanoidRootPart, "OnFire")
                    if p_u_90.HumanoidRootPart:FindFirstChild("FlameDamage") then
                        p_u_90.HumanoidRootPart.FlameDamage:Destroy()
                        return
                    end
                end
            else
                if not v_u_92 then
                    v_u_92 = p_u_91.Changed:Connect(v_u_94)
                end
                game.CollectionService:RemoveTag(p_u_90.HumanoidRootPart, "OnFire")
                if p_u_90.HumanoidRootPart:FindFirstChild("FlameDamage") then
                    p_u_90.HumanoidRootPart.FlameDamage:Destroy()
                end
            end
        elseif v_u_92 then
            v_u_92:Disconnect()
            v_u_92 = nil
        end
    end
    v_u_92 = p_u_91.Changed:Connect(v_u_94)
    p_u_91.Destroying:Once(function()
        -- upvalues: (ref) v_u_92, (ref) p_u_91, (ref) p_u_90
        if v_u_92 then
            v_u_92:Disconnect()
            v_u_92 = nil
        end
        p_u_91 = nil
        p_u_90 = nil
    end)
    p_u_90.Destroying:Once(function()
        -- upvalues: (ref) v_u_92, (ref) p_u_91, (ref) p_u_90
        if v_u_92 then
            v_u_92:Disconnect()
            v_u_92 = nil
        end
        p_u_91 = nil
        p_u_90 = nil
    end)
end
function v_u_1.meltObject(_, p95, p96) -- name: meltObject
    if p95:FindFirstChild("MeltHealth") then
        local v97 = p95.MeltHealth
        v97.Value = v97.Value - p96
        if p95.MeltHealth.Value <= 0 then
            p95:Destroy()
            return
        end
    else
        p95:Destroy()
    end
end
return v_u_1
