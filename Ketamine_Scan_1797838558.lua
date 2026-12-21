local v_u_1 = workspace.CurrentCamera
local v_u_2 = game:GetService("UserInputService")
local v_u_3 = game.Players.LocalPlayer
local v_u_4 = v_u_3:GetMouse()
local v_u_5 = script.Parent
local v_u_6 = v_u_5:WaitForChild("Hole")
local v_u_7 = v_u_5:WaitForChild("Handle")
v_u_7:WaitForChild("BulletTrail")
local _ = game.Players.LocalPlayer
local _ = workspace.CurrentCamera
local v_u_8 = v_u_5:WaitForChild("Uses")
local v_u_9 = v_u_5:WaitForChild("MaxAmmo")
local v_u_10 = v_u_5:WaitForChild("MaxUses")
v_u_5:WaitForChild("ReloadEvent")
game:GetService("TweenService")
local v_u_11 = v_u_3:WaitForChild("Settings")
local v_u_12 = game.ReplicatedStorage.RemoteEvent.SettingsEvent
local v_u_13 = require(game.ReplicatedStorage.Modules.CombatSystem)
require(game.ReplicatedStorage.Modules.Utilities)
local v_u_14 = v_u_3.Character
local v_u_15 = v_u_14:WaitForChild("Humanoid")
local v_u_16 = {}
local v_u_17 = false
repeat
    wait()
until v_u_15:IsDescendantOf(workspace)
game:GetService("MarketplaceService")
function numLerp(p18, p19, p20) -- name: numLerp
    return p18 + (p19 - p18) * p20
end
function _Reload(_) end
local v_u_21 = false
local v_u_22 = true
local v_u_23 = nil
v_u_5.Equipped:connect(function(p_u_24)
    -- upvalues: (copy) v_u_5, (copy) v_u_15, (ref) v_u_23, (copy) v_u_3, (copy) v_u_2, (ref) v_u_22, (copy) v_u_12, (copy) v_u_11, (copy) v_u_7, (ref) v_u_21, (copy) v_u_16
    if v_u_5:WaitForChild("Uses").Value > 0 then
        Pump = v_u_5.Parent.Humanoid.Animator:LoadAnimation(v_u_5:WaitForChild("Pump"))
        Firing = v_u_15.Animator:LoadAnimation(v_u_5:WaitForChild("Firing"))
        Hold = v_u_15.Animator:LoadAnimation(v_u_5:WaitForChild("Hold"))
        Hold:Play()
        v_u_23 = game.ReplicatedStorage.GUIs.DurabilityGui:Clone()
        v_u_23.Parent = v_u_3.PlayerGui
        v_u_23.Link.Value = v_u_5.Uses
        if v_u_2.TouchEnabled == true and v_u_2.KeyboardEnabled == false then
            customMouseIcon = game.ReplicatedStorage.GUIs.CustomMouseIcon:Clone()
            customMouseIcon.Parent = v_u_3.PlayerGui
            mobileAimToggler = game.ReplicatedStorage.GUIs.MobileAimGui:Clone()
            mobileAimToggler.Parent = v_u_3.PlayerGui
            mobileAimToggler.Button.MouseButton1Click:Connect(function()
                -- upvalues: (ref) v_u_22, (ref) v_u_12
                v_u_22 = not v_u_22
                if v_u_22 then
                    mobileAimToggler.Button.TextLabel.Visible = false
                    customMouseIcon.Enabled = true
                    v_u_12:FireServer("MobileAim", "Center")
                else
                    mobileAimToggler.Button.TextLabel.Visible = true
                    customMouseIcon.Enabled = false
                    v_u_12:FireServer("MobileAim", "Free")
                end
            end)
            if v_u_11:WaitForChild("MobileAim").Value == "Free" then
                mobileAimToggler.Button.TextLabel.Visible = true
                customMouseIcon.Enabled = false
                v_u_22 = false
            end
        end
        guiclone2 = script.Parent:WaitForChild("HitCursor"):Clone()
        guiclone2.Parent = v_u_3.PlayerGui
        p_u_24.KeyDown:connect(function(p25)
            -- upvalues: (copy) p_u_24
            keyDown(p_u_24, p25)
        end)
        p_u_24.Icon = "rbxassetid://508768170"
        v_u_7.DrawWeapon:Play()
        v_u_21 = true
        v_u_16.AnimPlayed = v_u_15.Animator.AnimationPlayed:Connect(function()
            -- upvalues: (ref) v_u_15
            for _, v26 in ipairs(v_u_15.Animator:GetPlayingAnimationTracks()) do
                if v26.Name ~= "ToolNoneAnim" then
                    continue
                end
                v26:Stop()
            end
        end)
    end
end)
local v_u_27 = false
v_u_5.Activated:connect(function()
    -- upvalues: (ref) v_u_27, (ref) v_u_21, (copy) v_u_8, (copy) v_u_5, (ref) v_u_17, (copy) v_u_13, (copy) v_u_3, (copy) v_u_4, (ref) v_u_23, (copy) v_u_2, (ref) v_u_22, (copy) v_u_14, (copy) v_u_1, (copy) v_u_7
    if v_u_27 or (not v_u_21 or (v_u_8.Value <= 0 or (v_u_5.Parent.Humanoid.Health <= 0 or (Reloading or (v_u_17 or (v_u_13:isInCooldown(v_u_3, v_u_5) or not v_u_13:canActivateHumanTool(v_u_3, v_u_5))))))) then
        if not v_u_27 and (v_u_8.Value <= 0 and (v_u_5.Parent.Humanoid.Health > 0 and not (Reloading or v_u_17))) then
            v_u_27 = true
            v_u_17 = true
            v_u_5.FireEvent:FireServer(v_u_4.hit.p)
            wait(0.1)
            v_u_17 = false
            v_u_27 = false
        end
    else
        v_u_27 = true
        v_u_17 = true
        local v28 = v_u_4.hit.p
        v_u_5:WaitForChild("ActivateTick").Value = tick()
        if v_u_3.Character.Stats.Downed.Value == true then
            v_u_5:WaitForChild("ActivateTick").Value = tick() + 2
            for _, v29 in v_u_3.Backpack:GetChildren() do
                if v29 == v_u_5 then
                    continue
                end
                v_u_13:setCooldownTickOnTool(v29, tick())
            end
        end
        v_u_13:startCooldown(v_u_3, v_u_5)
        if v_u_23 then
            v_u_23:WaitForChild("CoolDownFrame"):WaitForChild("Activated").Value = true
        end
        if v_u_2.TouchEnabled == true and (v_u_2.KeyboardEnabled == false and v_u_22) then
            v28 = v_u_13:GetMobileAim(v_u_3).p
        end
        v_u_5.FireEvent:FireServer(v28)
        gun_Fire(v28)
        gun_Fire(v28)
        gun_Fire(v28)
        gun_Fire(v28)
        if v_u_3 and (v_u_14 and (v_u_14:FindFirstChild("Stats") and v_u_14.Stats.Downed.Value == false)) then
            Firing:Play()
        end
        math.random(-0.1, 0.1)
        require(script.Recoil):ShootRecoil(v_u_1)
        wait(v_u_5.Cooldown.Value + 0.3)
        Pump:Play()
        v_u_7.Pump:Play()
        wait(0.3)
        v_u_17 = false
        v_u_27 = false
    end
end)
v_u_5.Unequipped:connect(function()
    -- upvalues: (copy) v_u_16, (ref) v_u_21, (copy) v_u_4, (ref) v_u_23, (copy) v_u_2
    if Hold then
        Hold:Stop()
    end
    for _, v30 in pairs(v_u_16) do
        if not v30 then
            continue
        end
        v30:Disconnect()
    end
    v_u_21 = false
    v_u_4.Icon = ""
    if v_u_23 then
        v_u_23:Destroy()
        v_u_23 = nil
    end
    if customMouseIcon then
        customMouseIcon:Destroy()
        customMouseIcon = nil
    end
    if mobileAimToggler then
        mobileAimToggler:Destroy()
        mobileAimToggler = nil
    end
    v_u_2.MouseIconEnabled = true
    if guiclone2 then
        game.Debris:AddItem(guiclone2, 0)
    end
end)
function ray_Cast(p31, p32, p33)
    local v34, v35, v36 = workspace:FindPartOnRayWithIgnoreList(Ray.new(p31, p32 * 70), p33)
    if (v34 == nil or not (v34.Parent and v34.Parent:IsA("Accessory"))) and (v34 == nil or v34.Transparency ~= 1) then
        return v34, v35, v36
    end
    table.insert(p33, v34)
    return ray_Cast(p31, p32, p33)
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
function perp(p37) -- name: perp
    local v38 = p37.unit
    if v38 == Vector3.new(1, 0, 0) then
        return v38:Cross(Vector3.new(0, 0, 1))
    else
        return v38:Cross(Vector3.new(1, 0, 0))
    end
end
function misdirectvec(p39, p40) -- name: misdirectvec
    if p40 <= 0 then
        return p39
    end
    local v41 = perp(p39).unit
    local v42 = v41:Cross(p39).unit
    local v43 = 6.283185307179586 * math.random()
    local v44 = v41 * math.cos(v43) + v42 * math.sin(v43)
    return p39 * math.cos(p40) + v44 * math.sin(p40)
end
function gun_Fire(p45)
    -- upvalues: (copy) v_u_15, (copy) v_u_5, (copy) v_u_3, (copy) v_u_13, (copy) v_u_6
    local v46 = v_u_15.Torso.Position
    local v47 = (v_u_5.Hole.Position - p45).magnitude
    local v48 = p45.x + math.random(-0.05 * v47, 0.05 * v47)
    local v49 = p45.y + math.random(-0.05 * v47, 0.05 * v47)
    local v50 = p45.z + math.random(-0.05 * v47, 0.05 * v47)
    Vector3.new(v48, v49, v50)
    local v51 = {}
    if v_u_3.Character then
        local v52 = v_u_3.Character
        table.insert(v51, v52)
    end
    for _, v53 in pairs(workspace:GetChildren()) do
        if not v53:IsA("BasePart") or v53.Name ~= "ParticleEffect" then
            continue
        end
        table.insert(v51, v53)
    end
    local v54 = (p45 - v46).Unit
    local v55 = ray_Cast
    local v56 = misdirectvec
    local v57 = math.random(0, 15)
    local v58, v59, v60 = v55(v46, v56(v54, (math.rad(v57))), v51)
    v_u_13:createBulletTrail(v_u_6, v59)
    if v58 then
        local v61 = v58.Parent:FindFirstChild("Humanoid")
        if v61 then
            v_u_5.DamageEvent:FireServer(v61, v58, v59)
            spawn(hitcursor)
            return
        end
        v_u_5.DamageEvent:FireServer(nil, v58, v59, v60)
    end
end
function keyDown(p62, p63)
    -- upvalues: (ref) v_u_21, (copy) v_u_8, (copy) v_u_10, (copy) v_u_9
    if p63 == "r" and (v_u_21 and (v_u_8.Value ~= v_u_10.Value and (v_u_9.Value > 0 and not Reloading))) then
        _Reload(p62)
    end
end
