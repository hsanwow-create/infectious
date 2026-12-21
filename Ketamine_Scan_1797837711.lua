local v_u_1 = workspace.CurrentCamera
local v_u_2 = game:GetService("UserInputService")
local v_u_3 = game.Players.LocalPlayer
local v_u_4 = v_u_3:GetMouse()
local v_u_5 = script.Parent
v_u_5:WaitForChild("Hole")
local v_u_6 = v_u_5:WaitForChild("Handle")
local v_u_7 = v_u_6:WaitForChild("BulletTrail")
local v_u_8 = game.Players.LocalPlayer
local _ = workspace.CurrentCamera
local v_u_9 = v_u_5:WaitForChild("Uses")
local v_u_10 = v_u_5:WaitForChild("MaxAmmo")
local v_u_11 = v_u_5:WaitForChild("MaxUses")
v_u_5:WaitForChild("ReloadEvent")
game:GetService("TweenService")
local v_u_12 = false
local v_u_13 = v_u_3:WaitForChild("Settings")
local v_u_14 = game.ReplicatedStorage.RemoteEvent.SettingsEvent
local v_u_15 = require(game.ReplicatedStorage.Modules.CombatSystem)
local v_u_16 = require(game.ReplicatedStorage.Modules.Marketplace).Inventory
game:GetService("MarketplaceService")
function numLerp(p17, p18, p19) -- name: numLerp
    return p17 + (p18 - p17) * p19
end
function _Reload(_) end
function createBulletTrail(p20, p21) -- name: createBulletTrail
    -- upvalues: (copy) v_u_7
    if p20 and p21 then
        local v22 = Instance.new("Part")
        v22.CFrame = CFrame.new(p20.Position)
        v22.Size = Vector3.new(0.2, 0.2, 0.2)
        v22.Name = "BulletTrail"
        v22.Anchored = true
        v22.Transparency = 1
        v22.CanCollide = false
        v22.Parent = workspace
        local v23 = Instance.new("Attachment", v22)
        v23.Position = Vector3.new(0.1, 0, 0)
        local v24 = Instance.new("Attachment", v22)
        v24.Position = Vector3.new(-0.1, 0, 0)
        local v25 = v_u_7:Clone()
        v25.Attachment0 = v23
        v25.Attachment1 = v24
        v25.Parent = v22
        v25.Enabled = false
        wait()
        v22.CFrame = CFrame.new(p21)
        game.Debris:AddItem(v22, 1)
    end
end
local v_u_26 = false
local v_u_27 = true
local v_u_28 = nil
local v_u_29 = nil
local v_u_30 = nil
local v_u_31 = false
v_u_5.Equipped:Connect(function(p_u_32)
    -- upvalues: (copy) v_u_5, (ref) v_u_29, (copy) v_u_3, (copy) v_u_16, (ref) v_u_30, (ref) v_u_31, (copy) v_u_6, (ref) v_u_28, (copy) v_u_2, (ref) v_u_27, (copy) v_u_14, (copy) v_u_13, (ref) v_u_26, (copy) v_u_15, (copy) v_u_8
    if v_u_5:WaitForChild("Uses").Value > 0 then
        if v_u_29 or v_u_3.Marketplace.Animations["Human Animations"]["Handgun Animations"].Equipped.Value == "Default" then
            if v_u_3.Marketplace.Animations["Human Animations"]["Handgun Animations"].Equipped.Value == "Default" then
                v_u_29 = nil
            end
        else
            local v33 = v_u_3.Marketplace.Animations["Human Animations"]["Handgun Animations"].Equipped.Value
            local v34 = v_u_16.Animations["Human Animations"]["Handgun Animations"]
            local v35 = nil
            for _, v36 in pairs(v34) do
                if v36.Name ~= v33 then
                    continue
                end
                v35 = v36
            end
            if v33 and (v35 and (v_u_3 and (v_u_3.Character and (v_u_3.Character:FindFirstChild("Humanoid") and v_u_3.Character.Humanoid:FindFirstChild("Animator"))))) then
                local v37 = Instance.new("Animation")
                v37.Parent = script
                v37.Name = "Equip"
                v37.AnimationId = v35.AnimationId
                v_u_29 = v_u_3.Character.Humanoid.Animator:LoadAnimation(v37)
            end
        end
        v_u_30 = v_u_3.Character.Humanoid.Animator:LoadAnimation(v_u_5.PreHold)
        if not v_u_31 then
            v_u_30:Play()
            v_u_30:GetMarkerReachedSignal("SlideForward"):Connect(function()
                -- upvalues: (ref) v_u_5
                v_u_5.Slide.Weld.C1 = CFrame.new(0, 0, 0)
            end)
            v_u_30:GetMarkerReachedSignal("SlideBack"):Connect(function()
                -- upvalues: (ref) v_u_5, (ref) v_u_6
                v_u_5.Slide.Weld.C1 = CFrame.new(0, 0, 0.5)
                v_u_5.ReloadEvent:FireServer("PlayBoltSound")
                v_u_6:WaitForChild("RackSlide"):Play()
            end)
            v_u_30:GetMarkerReachedSignal("End"):Connect(function()
                -- upvalues: (ref) v_u_5, (ref) v_u_31
                v_u_5.Slide.Weld.C1 = CFrame.new(0, 0, 0)
                v_u_31 = true
            end)
        end
        if v_u_29 then
            v_u_29:Play()
        end
        v_u_28 = game.ReplicatedStorage.GUIs.DurabilityGui:Clone()
        v_u_28.Parent = v_u_3.PlayerGui
        v_u_28.Link.Value = v_u_5.Uses
        if v_u_2.TouchEnabled == true and v_u_2.KeyboardEnabled == false then
            customMouseIcon = game.ReplicatedStorage.GUIs.CustomMouseIcon:Clone()
            customMouseIcon.Parent = v_u_3.PlayerGui
            mobileAimToggler = game.ReplicatedStorage.GUIs.MobileAimGui:Clone()
            mobileAimToggler.Parent = v_u_3.PlayerGui
            mobileAimToggler.Button.MouseButton1Click:Connect(function()
                -- upvalues: (ref) v_u_27, (ref) v_u_14
                v_u_27 = not v_u_27
                if v_u_27 then
                    mobileAimToggler.Button.TextLabel.Visible = false
                    customMouseIcon.Enabled = true
                    v_u_14:FireServer("MobileAim", "Center")
                else
                    mobileAimToggler.Button.TextLabel.Visible = true
                    customMouseIcon.Enabled = false
                    v_u_14:FireServer("MobileAim", "Free")
                end
            end)
            if v_u_13:WaitForChild("MobileAim").Value == "Free" then
                mobileAimToggler.Button.TextLabel.Visible = true
                customMouseIcon.Enabled = false
                v_u_27 = false
            end
        end
        guiclone2 = script.Parent:WaitForChild("HitCursor"):Clone()
        guiclone2.Parent = v_u_3.PlayerGui
        p_u_32.KeyDown:connect(function(p38)
            -- upvalues: (copy) p_u_32
            keyDown(p_u_32, p38)
        end)
        p_u_32.Icon = "rbxassetid://508768170"
        v_u_6.DrawWeapon:Play()
        v_u_26 = true
        v_u_15:ToolOutSetting(v_u_8.Character, true)
    end
end)
local v_u_39 = false
v_u_5.Activated:connect(function()
    -- upvalues: (ref) v_u_31, (ref) v_u_39, (ref) v_u_26, (copy) v_u_9, (copy) v_u_5, (copy) v_u_15, (copy) v_u_3, (ref) v_u_12, (ref) v_u_28, (copy) v_u_4, (copy) v_u_2, (ref) v_u_27, (copy) v_u_1
    if v_u_31 and (not v_u_39 and (v_u_26 and (v_u_9.Value > 0 and (v_u_5.Parent.Humanoid.Health > 0 and (not v_u_15:isInCooldown(v_u_3, v_u_5) and (v_u_15:canActivateHumanTool(v_u_3, v_u_5) and not (Reloading or v_u_12))))))) then
        v_u_39 = true
        v_u_12 = true
        v_u_5:WaitForChild("ActivateTick").Value = tick()
        v_u_15:startCooldown(v_u_3, v_u_5)
        if v_u_28 then
            v_u_28:WaitForChild("CoolDownFrame"):WaitForChild("Activated").Value = true
        end
        local v40 = v_u_4.hit.p
        if v_u_2.TouchEnabled == true and (v_u_2.KeyboardEnabled == false and v_u_27) then
            v40 = v_u_15:GetMobileAim(v_u_3).p
        end
        v_u_5.FireEvent:FireServer(v40)
        gun_Fire(v40)
        math.random(-0.1, 0.1)
        require(script.Recoil):ShootRecoil(v_u_1)
        wait(v_u_5.Cooldown.Value)
        v_u_12 = false
        v_u_39 = false
    elseif not v_u_39 and (v_u_9.Value <= 0 and (v_u_5.Parent.Humanoid.Health > 0 and not (Reloading or v_u_12))) then
        v_u_39 = true
        v_u_12 = true
        v_u_5.FireEvent:FireServer(v_u_4.hit.p)
        wait(0.1)
        v_u_12 = false
        v_u_39 = false
    end
end)
v_u_5.Unequipped:connect(function()
    -- upvalues: (copy) v_u_15, (copy) v_u_8, (ref) v_u_29, (ref) v_u_30, (ref) v_u_26, (copy) v_u_4, (ref) v_u_28, (copy) v_u_2
    v_u_15:ToolOutSetting(v_u_8.Character, false)
    if v_u_29 then
        v_u_29:Stop()
        v_u_29 = nil
    end
    if v_u_30 then
        v_u_30:Stop()
        v_u_30 = nil
    end
    if customMouseIcon then
        customMouseIcon:Destroy()
        customMouseIcon = nil
    end
    if mobileAimToggler then
        mobileAimToggler:Destroy()
        mobileAimToggler = nil
    end
    v_u_26 = false
    v_u_4.Icon = ""
    if v_u_28 then
        v_u_28:Destroy()
        v_u_28 = nil
    end
    v_u_2.MouseIconEnabled = true
    if guiclone2 then
        game.Debris:AddItem(guiclone2, 0)
    end
end)
function ray_Cast(p41, p42, p43)
    local v44 = (p42 - p41).unit
    local v45, v46, v47 = workspace:FindPartOnRayWithIgnoreList(Ray.new(p41, v44 * 70), p43)
    if (v45 == nil or not v45.Parent:IsA("Accessory")) and (v45 == nil or v45.Transparency ~= 1) then
        return v45, v46, v47
    end
    table.insert(p43, v45)
    return ray_Cast(p41, p42, p43)
end
function hitcursor() -- name: hitcursor
    if guiclone2 and guiclone2:FindFirstChild("ImageLabel") then
        guiclone2.ImageLabel.Visible = true
    end
    wait(1)
    if guiclone2 and guiclone2:FindFirstChild("ImageLabel") then
        guiclone2.ImageLabel.Visible = false
    end
end
function gun_Fire(p48)
    -- upvalues: (copy) v_u_5, (copy) v_u_3
    local v49 = v_u_5.Hole.Position
    local v50 = v_u_5.Hole.Position
    local v51 = (v50 - p48).magnitude
    local v52 = p48.x + math.random(-0 * v51, 0 * v51)
    local v53 = p48.y + math.random(-0 * v51, 0 * v51)
    local v54 = p48.z + math.random(-0 * v51, 0 * v51)
    local v55 = Vector3.new(v52, v53, v54)
    local v56 = {}
    if v_u_3.Character then
        local v57 = v_u_3.Character
        table.insert(v56, v57)
    end
    for _, v58 in pairs(workspace:GetChildren()) do
        if not v58:IsA("BasePart") or v58.Name ~= "ParticleEffect" then
            continue
        end
        table.insert(v56, v58)
    end
    local v59, v60, v61 = ray_Cast(v49, v55, v56)
    local _ = (v50 - v60).magnitude
    CFrame.new(v50, v60)
    if v59 then
        local v62 = v59.Parent:FindFirstChild("Humanoid")
        if v62 then
            v_u_5.DamageEvent:FireServer(v62, v59, v60)
            spawn(hitcursor)
            return
        end
        v_u_5.DamageEvent:FireServer(nil, v59, v60, v61)
    end
end
function keyDown(p63, p64)
    -- upvalues: (ref) v_u_26, (copy) v_u_9, (copy) v_u_11, (copy) v_u_10
    if p64 == "r" and (v_u_26 and (v_u_9.Value ~= v_u_11.Value and (v_u_10.Value > 0 and not Reloading))) then
        _Reload(p63)
    end
end
