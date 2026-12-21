local v_u_1 = game:GetService("Players")
game:GetService("RunService")
local v_u_2 = game:GetService("Debris")
local v_u_3 = game:GetService("ContentProvider")
local v_u_4 = {}
local v_u_5 = {
    ["Radius"] = 150,
    ["SoundHitPosition"] = 0.34,
    ["LateTolerance"] = 0.2,
    ["SilentFallbackDelay"] = 0.4,
    ["MaximumWait"] = 1.5,
    ["AudioLoadTimeout"] = 10,
    ["WhiteDuration"] = 0.045,
    ["InkDuration"] = 0.07,
    ["FadeDuration"] = 0.16,
    ["Cooldown"] = 0.65,
    ["RayCount"] = 42,
    ["White"] = nil,
    ["Ink"] = nil,
    ["Violet"] = nil,
    ["RecoveryTint"] = nil,
    ["White"] = Color3.fromRGB(252, 249, 255),
    ["Ink"] = Color3.fromRGB(9, 3, 17),
    ["Violet"] = Color3.fromRGB(155, 68, 255),
    ["RecoveryTint"] = Color3.fromRGB(220, 181, 255)
}
function v_u_4.PlayStomp(p_u_6, p7, p8) -- name: PlayStomp
    -- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_3, (copy) v_u_1, (copy) v_u_4
    if typeof(p7) ~= "Instance" or (not p7:IsA("Sound") or p7.SoundId == "") then
        return false, "missing-blast-template"
    end
    local v9 = typeof(p_u_6) == "Instance" and p_u_6:IsA("Model")
    if v9 then
        if p_u_6 then
            v9 = p_u_6:FindFirstChild("HumanoidRootPart")
        else
            v9 = p_u_6
        end
    end
    local v_u_10
    if v9 and v9:IsDescendantOf(workspace) then
        v_u_10 = nil
    else
        if typeof(p8) ~= "Vector3" then
            return false, "missing-audio-origin"
        end
        v9 = Instance.new("Part")
        v9.Name = "GiantPotionBlast_LocalOrigin"
        v9.Size = Vector3.new(1, 1, 1)
        v9.Anchored = true
        v9.Transparency = 1
        v9.CanCollide = false
        v9.CanTouch = false
        v9.CanQuery = false
        v9.Position = p8
        v9.Parent = workspace
        v_u_10 = v9
    end
    local v_u_11 = p7:Clone()
    v_u_11.Name = "GiantPotionBlast_Local"
    v_u_11:Stop()
    v_u_11.TimePosition = 0
    v_u_11.Looped = false
    v_u_11.PlayOnRemove = false
    v_u_11.Parent = v9
    local v12 = v_u_11.PlaybackSpeed
    local v_u_13 = math.max(v12, 0.01)
    local v14 = timingAttribute("BlastSpikeTime", v_u_5.SoundHitPosition, 0, 30) + timingAttribute("ImpactDelay", 0, -1, 5) * v_u_13
    local v_u_15 = math.max(0, v14)
    local v_u_16 = timingAttribute("BlastStartTime", 0.3, 0, 30)
    local v_u_17 = false
    local v_u_18 = false
    local v_u_19 = nil
    local v_u_20 = nil
    local function v21() -- name: cleanup
        -- upvalues: (ref) v_u_18, (copy) v_u_11, (ref) v_u_19, (ref) v_u_20, (ref) v_u_10
        if not v_u_18 then
            v_u_18 = true
            activeBlasts[v_u_11] = nil
            if v_u_19 then
                v_u_19:Disconnect()
            end
            if v_u_20 then
                v_u_20:Disconnect()
            end
            v_u_11:Destroy()
            if v_u_10 then
                v_u_10:Destroy()
            end
        end
    end
    activeBlasts[v_u_11] = v21
    v_u_19 = v_u_11.Ended:Connect(v21)
    v_u_20 = v_u_11.Destroying:Connect(v21)
    local v22 = v_u_2
    local v23 = v_u_5.AudioLoadTimeout
    local v24 = p7.TimeLength
    v22:AddItem(v_u_11, v23 + math.max(v24, 15) + 3)
    task.delay(v_u_5.AudioLoadTimeout, function()
        -- upvalues: (ref) v_u_17, (ref) v_u_18, (copy) v_u_11, (ref) v_u_19, (ref) v_u_20, (ref) v_u_10
        if not v_u_17 then
            if v_u_18 then
                return
            end
            v_u_18 = true
            activeBlasts[v_u_11] = nil
            if v_u_19 then
                v_u_19:Disconnect()
            end
            if v_u_20 then
                v_u_20:Disconnect()
            end
            v_u_11:Destroy()
            if v_u_10 then
                v_u_10:Destroy()
            end
        end
    end)
    task.spawn(function()
        -- upvalues: (copy) v_u_11, (ref) v_u_3, (ref) v_u_18, (ref) v_u_19, (ref) v_u_20, (ref) v_u_10, (ref) v_u_17, (copy) v_u_16, (copy) v_u_15, (ref) v_u_1, (ref) v_u_4, (copy) p_u_6, (copy) v_u_13, (ref) v_u_5
        if not v_u_11.IsLoaded then
            local function v25()
                -- upvalues: (ref) v_u_3, (ref) v_u_11
                v_u_3:PreloadAsync({ v_u_11 })
            end
            if not pcall(v25) then
                if not v_u_18 then
                    v_u_18 = true
                    activeBlasts[v_u_11] = nil
                    if v_u_19 then
                        v_u_19:Disconnect()
                    end
                    if v_u_20 then
                        v_u_20:Disconnect()
                    end
                    v_u_11:Destroy()
                    if v_u_10 then
                        v_u_10:Destroy()
                    end
                end
            end
        end
        if v_u_18 or not (v_u_11.Parent and v_u_11.IsLoaded) then
            if not v_u_18 then
                v_u_18 = true
                activeBlasts[v_u_11] = nil
                if v_u_19 then
                    v_u_19:Disconnect()
                end
                if v_u_20 then
                    v_u_20:Disconnect()
                end
                v_u_11:Destroy()
                if v_u_10 then
                    v_u_10:Destroy()
                end
            end
        else
            v_u_17 = true
            local v26 = v_u_11
            local v27 = v_u_16
            local v28 = v_u_15
            local v29 = v_u_11.TimeLength - 0.001
            local v30 = math.max(0, v29)
            v26.TimePosition = math.min(v27, v28, v30)
            local v31 = v_u_1.LocalPlayer
            if v31:FindFirstChild("Settings") and (v31.Settings:FindFirstChild("EpsilepsyMode") and v31.Settings.EpsilepsyMode.Value == false) then
                v_u_4.Play(p_u_6, v_u_11, {
                    ["HitPosition"] = v_u_15,
                    ["MaximumWait"] = v_u_15 / v_u_13 + v_u_5.MaximumWait
                })
            end
            v_u_11:Play()
            return
        end
    end)
    return true, "loading", v_u_11
end
function v_u_4.Stop() -- name: Stop
    local v32 = {}
    for _, v33 in activeBlasts do
        table.insert(v32, v33)
    end
    for _, v34 in v32 do
        v34()
    end
end
return v_u_4
