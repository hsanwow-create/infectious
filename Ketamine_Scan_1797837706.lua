local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("Debris")
local v_u_4 = game:GetService("ContentProvider")
local v_u_5 = {}
local v_u_6 = {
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
local v_u_7 = nil
local v_u_8 = (-1 / 0)
local function v_u_29(p_u_9, p_u_10, p11) -- name: visibleBodyPoint
    local v_u_12 = { p_u_10 }
    if p11 ~= p_u_9 then
        table.insert(v_u_12, p11)
    end
    local v13 = workspace:FindFirstChild("Particles")
    if v13 then
        table.insert(v_u_12, v13)
    end
    local v_u_14 = RaycastParams.new()
    v_u_14.FilterType = Enum.RaycastFilterType.Exclude
    v_u_14.IgnoreWater = true
    local v_u_15 = p_u_10.CFrame.Position
    local function v23(p16) -- name: visible
        -- upvalues: (copy) p_u_10, (copy) v_u_15, (copy) v_u_12, (copy) v_u_14, (copy) p_u_9
        local v17, v18 = p_u_10:WorldToViewportPoint(p16)
        if not v18 or v17.Z <= 0 then
            return false
        end
        local v19 = p16 - v_u_15
        if v19.Magnitude < 0.05 then
            return false
        end
        local v20 = table.clone(v_u_12)
        for _ = 1, 12 do
            v_u_14.FilterDescendantsInstances = v20
            local v21 = workspace:Raycast(v_u_15, v19, v_u_14)
            if not v21 then
                return true
            end
            local v22 = v21.Instance
            if not v22:IsA("BasePart") or (1 - v22.Transparency) * (1 - v22.LocalTransparencyModifier) > 0.05 then
                return v22:IsDescendantOf(p_u_9)
            end
            table.insert(v20, v22)
        end
        return false
    end
    for _, v24 in p_u_9:GetChildren() do
        if not v24:IsA("BasePart") or (v24.Name == "HumanoidRootPart" or (1 - v24.Transparency) * (1 - v24.LocalTransparencyModifier) <= 0.05) then
            continue
        end
        if v23(v24.Position) then
            return v24.Position
        end
        for _, v25 in { -0.45, 0.45 } do
            for _, v26 in { -0.45, 0.45 } do
                for _, v27 in { -0.45, 0.45 } do
                    local v28 = v24.CFrame:PointToWorldSpace(v24.Size * Vector3.new(v25, v26, v27))
                    if not v23(v28) then
                        continue
                    end
                    return v28
                end
            end
        end
    end
    return nil
end
function v_u_5.CanPlay(p30) -- name: CanPlay
    -- upvalues: (copy) v_u_1, (copy) v_u_6, (copy) v_u_29
    if typeof(p30) == "Instance" and (p30:IsA("Model") and p30:IsDescendantOf(workspace)) then
        local v31 = v_u_1.LocalPlayer
        if v31 then
            v31 = v31.Character
        end
        local v32
        if v31 then
            v32 = v31:FindFirstChild("HumanoidRootPart")
        else
            v32 = v31
        end
        local v33
        if p30 then
            v33 = p30:FindFirstChild("HumanoidRootPart")
        else
            v33 = p30
        end
        local v34 = workspace.CurrentCamera
        if v32 and (v33 and v34) then
            if (v32.Position - v33.Position).Magnitude > v_u_6.Radius then
                return false, "out-of-range"
            elseif v_u_29(p30, v34, v31) then
                return true, "visible"
            else
                return false, "not-visible"
            end
        else
            return false, "missing-view"
        end
    else
        return false, "missing-subject"
    end
end
local function v_u_57(p35, p36, p37) -- name: buildFlash
    -- upvalues: (copy) v_u_6
    local v38 = Instance.new("ScreenGui")
    v38.Name = "GiantPotionV4_ImpactGui"
    v38.IgnoreGuiInset = true
    v38.ResetOnSpawn = false
    v38.DisplayOrder = 1200
    v38.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v38.Enabled = false
    local v39 = Instance.new("Frame")
    v39.Name = "Flash"
    v39.Size = UDim2.fromScale(1, 1)
    v39.BorderSizePixel = 0
    v39.BackgroundColor3 = v_u_6.White
    v39.BackgroundTransparency = 0.015
    v39.Parent = v38
    local v40 = Instance.new("ViewportFrame")
    v40.Name = "InkSilhouette"
    v40.Size = UDim2.fromScale(1, 1)
    v40.BackgroundTransparency = 1
    v40.Ambient = Color3.new(1, 1, 1)
    v40.LightColor = Color3.new(0, 0, 0)
    v40.ImageColor3 = v_u_6.Ink
    v40.ZIndex = 3
    v40.Parent = v38
    local v41 = Instance.new("Camera")
    v41.CFrame = p36.CFrame
    v41.FieldOfView = p36.FieldOfView
    v41.Parent = v40
    v40.CurrentCamera = v41
    local v42 = Instance.new("WorldModel")
    v42.Parent = v40
    local v43 = {}
    for _, v44 in p35:GetDescendants() do
        if not v44:IsA("BasePart") or (v44.Name == "HumanoidRootPart" or (v44:FindFirstAncestorWhichIsA("Tool") or (1 - v44.Transparency) * (1 - v44.LocalTransparencyModifier) <= 0.05)) then
            continue
        end
        local v45 = v44:Clone()
        if not v45 then
            v45 = Instance.new("Part")
            v45.Size = v44.Size
            v45.CFrame = v44.CFrame
        end
        for _, v46 in v45:GetChildren() do
            if v46:IsA("DataModelMesh") then
                if v46:IsA("SpecialMesh") then
                    v46.TextureId = ""
                end
                v46.VertexColor = Vector3.new(1, 1, 1)
            else
                v46:Destroy()
            end
        end
        if v45:IsA("MeshPart") then
            v45.TextureID = ""
        end
        v45.Color = Color3.new(1, 1, 1)
        v45.Material = Enum.Material.SmoothPlastic
        v45.Reflectance = 0
        v45.Transparency = 0
        v45.LocalTransparencyModifier = 0
        v45.Anchored = true
        v45.CanCollide = false
        v45.CanTouch = false
        v45.CanQuery = false
        v45.CastShadow = false
        v45.Parent = v42
        table.insert(v43, {
            ["source"] = v44,
            ["copy"] = v45
        })
    end
    local v47 = Random.new(417)
    local v48 = {}
    for v49 = 1, v_u_6.RayCount do
        local v50 = Instance.new("Frame")
        v50.Name = "InkRay"
        v50.AnchorPoint = Vector2.new(0.5, 0.5)
        v50.BorderSizePixel = 0
        v50.BackgroundColor3 = v_u_6.Ink
        v50.ZIndex = 2
        local v51 = Instance.new("UIGradient")
        v51.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 1),
            NumberSequenceKeypoint.new(0.1, 0),
            NumberSequenceKeypoint.new(0.75, 0),
            NumberSequenceKeypoint.new(1, 0.75)
        })
        v51.Parent = v50
        v50.Parent = v38
        local v52 = {
            ["frame"] = v50,
            ["angle"] = v49 * 3.141592653589793 * 2 / v_u_6.RayCount + v47:NextNumber(-0.035, 0.035),
            ["inner"] = v47:NextNumber(0.1, 0.25),
            ["width"] = v47:NextNumber(2, 11)
        }
        table.insert(v48, v52)
    end
    local v53 = {}
    for _ = 1, 2 do
        local v54 = Instance.new("Frame")
        v54.Name = "ShockRing"
        v54.AnchorPoint = Vector2.new(0.5, 0.5)
        v54.BackgroundTransparency = 1
        v54.ZIndex = 2
        local v55 = Instance.new("UICorner")
        v55.CornerRadius = UDim.new(0.5, 0)
        v55.Parent = v54
        local v56 = Instance.new("UIStroke")
        v56.Color = v_u_6.Ink
        v56.Thickness = 10
        v56.Parent = v54
        v54.Parent = v38
        table.insert(v53, {
            ["frame"] = v54,
            ["stroke"] = v56
        })
    end
    v38.Parent = p37
    return {
        ["gui"] = v38,
        ["backdrop"] = v39,
        ["viewport"] = v40,
        ["camera"] = v41,
        ["copies"] = v43,
        ["rays"] = v48,
        ["rings"] = v53
    }
end
local function v_u_91(p58, p59, p60, p61) -- name: drawFlash
    -- upvalues: (copy) v_u_6
    local v62 = v_u_6.WhiteDuration
    local v63 = v62 + v_u_6.InkDuration
    local v64 = (p61 - v63) / v_u_6.FadeDuration
    local v65 = math.clamp(v64, 0, 1)
    local v66
    if v62 <= p61 then
        v66 = p61 < v63
    else
        v66 = false
    end
    local v67 = v66 and v_u_6.White or v_u_6.Ink
    p58.backdrop.BackgroundColor3 = v66 and v_u_6.Ink or v_u_6.White
    p58.backdrop.BackgroundTransparency = p61 < v63 and 0.015 or v65 * 0.85 + 0.15
    p58.viewport.ImageColor3 = v66 and v_u_6.White or v_u_6.Ink
    p58.viewport.ImageTransparency = v65
    p58.camera.CFrame = p60.CFrame
    p58.camera.FieldOfView = p60.FieldOfView
    for _, v68 in p58.copies do
        if not v68.source.Parent then
            continue
        end
        v68.copy.CFrame = v68.source.CFrame
        v68.copy.Size = v68.source.Size
    end
    local v69 = p60:WorldToViewportPoint(p59.HumanoidRootPart.Position)
    local v70 = Vector2.new(v69.X, v69.Y)
    local v71 = p60.ViewportSize
    local v72 = v71.Magnitude
    local v73 = v71.Y / 900
    for _, v74 in p58.rays do
        local v75 = v72 * (v74.inner + p61 * 0.9)
        local v76 = v72 * 0.65
        local v77 = Vector2.new
        local v78 = v74.angle
        local v79 = math.cos(v78)
        local v80 = v74.angle
        local v81 = v70 + v77(v79, (math.sin(v80))) * (v75 + v76 / 2)
        v74.frame.Position = UDim2.fromOffset(v81.X, v81.Y)
        v74.frame.Size = UDim2.fromOffset(v76, v74.width * v73 * (1 - v65 * 0.7))
        local v82 = v74.frame
        local v83 = v74.angle
        v82.Rotation = math.deg(v83)
        local v84 = v74.frame
        local v85
        if v63 <= p61 then
            v85 = v_u_6.Violet or v67
        else
            v85 = v67
        end
        v84.BackgroundColor3 = v85
        v74.frame.BackgroundTransparency = v65
    end
    for v86, v87 in p58.rings do
        local v88 = v71.Y
        local v89 = p61 - (v86 - 1) * 0.025
        local v90 = v88 * (math.max(0, v89) * 9 + 0.08)
        v87.frame.Position = UDim2.fromOffset(v70.X, v70.Y)
        v87.frame.Size = UDim2.fromOffset(v90, v90)
        v87.stroke.Color = v67
        v87.stroke.Thickness = (v86 == 1 and 15 or 5) * v73 * (1 - v65 * 0.85)
        v87.stroke.Transparency = v65 * 0.85 + 0.15
    end
end
function v_u_5.Play(p_u_92, p_u_93, p94) -- name: Play
    -- upvalues: (copy) v_u_5, (ref) v_u_7, (ref) v_u_8, (copy) v_u_6, (copy) v_u_1, (copy) v_u_57, (copy) v_u_3, (copy) v_u_91, (copy) v_u_2
    local v95, v96 = v_u_5.CanPlay(p_u_92)
    if not v95 then
        return false, v96
    end
    if v_u_7 or os.clock() - v_u_8 < v_u_6.Cooldown then
        return false, "cooldown"
    end
    local v_u_97 = workspace.CurrentCamera
    local v_u_98 = v_u_1.LocalPlayer
    local v_u_99 = v_u_98.Character
    local v100 = v_u_98:FindFirstChildWhichIsA("PlayerGui")
    if not v100 then
        return false, "missing-player-gui"
    end
    local v_u_101
    if typeof(p_u_93) == "Instance" then
        v_u_101 = p_u_93:IsA("Sound")
    else
        v_u_101 = false
    end
    local v_u_102 = p94 and p94.HitPosition or v_u_6.SoundHitPosition
    local v_u_103 = p94 and p94.MaximumWait or v_u_6.MaximumWait
    local v_u_104 = v_u_57(p_u_92, v_u_97, v100)
    local v_u_105 = os.clock()
    local v_u_106 = nil
    local v_u_107 = nil
    local v_u_108 = nil
    local v_u_109 = nil
    local v_u_110 = false
    v_u_7 = function() -- name: cleanup
        -- upvalues: (ref) v_u_110, (ref) v_u_109, (copy) v_u_104, (ref) v_u_107, (ref) v_u_108, (ref) v_u_7
        if not v_u_110 then
            v_u_110 = true
            if v_u_109 then
                v_u_109:Disconnect()
            end
            v_u_104.gui:Destroy()
            if v_u_107 then
                v_u_107:Destroy()
            end
            if v_u_108 then
                v_u_108:Destroy()
            end
            v_u_7 = nil
        end
    end
    v_u_3:AddItem(v_u_104.gui, v_u_103 + 2)
    local function v_u_111() -- name: beginFlash
        -- upvalues: (ref) v_u_106, (ref) v_u_8, (ref) v_u_107, (copy) v_u_97, (ref) v_u_108, (ref) v_u_3, (ref) v_u_91, (copy) v_u_104, (copy) p_u_92
        v_u_106 = os.clock()
        v_u_8 = v_u_106
        v_u_107 = Instance.new("ColorCorrectionEffect")
        v_u_107.Name = "GiantPotionV4_ImpactColor"
        v_u_107.Parent = v_u_97
        v_u_108 = Instance.new("BloomEffect")
        v_u_108.Name = "GiantPotionV4_ImpactBloom"
        v_u_108.Size = 40
        v_u_108.Threshold = 0.6
        v_u_108.Parent = v_u_97
        v_u_3:AddItem(v_u_107, 1)
        v_u_3:AddItem(v_u_108, 1)
        v_u_91(v_u_104, p_u_92, v_u_97, 0)
        v_u_104.gui.Enabled = true
    end
    v_u_109 = v_u_2.RenderStepped:Connect(function()
        -- upvalues: (copy) v_u_97, (copy) v_u_98, (copy) v_u_99, (copy) v_u_104, (ref) v_u_5, (copy) p_u_92, (ref) v_u_110, (ref) v_u_109, (ref) v_u_107, (ref) v_u_108, (ref) v_u_7, (ref) v_u_106, (copy) v_u_101, (copy) p_u_93, (copy) v_u_102, (ref) v_u_6, (copy) v_u_111, (copy) v_u_105, (copy) v_u_103, (ref) v_u_91
        if workspace.CurrentCamera == v_u_97 and (v_u_98.Character == v_u_99 and (v_u_104.gui.Parent and v_u_5.CanPlay(p_u_92))) then
            local v112 = os.clock()
            if v_u_106 then
                local v113 = v112 - v_u_106
                if v_u_6.WhiteDuration + v_u_6.InkDuration + v_u_6.FadeDuration <= v113 then
                    if not v_u_110 then
                        v_u_110 = true
                        if v_u_109 then
                            v_u_109:Disconnect()
                        end
                        v_u_104.gui:Destroy()
                        if v_u_107 then
                            v_u_107:Destroy()
                        end
                        if v_u_108 then
                            v_u_108:Destroy()
                        end
                        v_u_7 = nil
                    end
                else
                    v_u_91(v_u_104, p_u_92, v_u_97, v113)
                    local v114 = (v113 - v_u_6.WhiteDuration - v_u_6.InkDuration) / v_u_6.FadeDuration
                    local v115 = math.clamp(v114, 0, 1)
                    v_u_107.Saturation = (1 - v115) * -0.65
                    v_u_107.Contrast = (1 - v115) * 0.7
                    v_u_107.Brightness = (1 - v115) * 0.16
                    v_u_107.TintColor = v_u_6.RecoveryTint:Lerp(Color3.new(1, 1, 1), v115)
                    v_u_108.Intensity = (1 - v115) * 2.5
                    return
                end
            else
                if v_u_101 then
                    if not p_u_93.Parent then
                        if not v_u_110 then
                            v_u_110 = true
                            if v_u_109 then
                                v_u_109:Disconnect()
                            end
                            v_u_104.gui:Destroy()
                            if v_u_107 then
                                v_u_107:Destroy()
                            end
                            if v_u_108 then
                                v_u_108:Destroy()
                            end
                            v_u_7 = nil
                        end
                    end
                    if p_u_93.IsLoaded and p_u_93.IsPlaying then
                        local v116 = p_u_93.TimePosition
                        if v_u_102 + v_u_6.LateTolerance < v116 then
                            if not v_u_110 then
                                v_u_110 = true
                                if v_u_109 then
                                    v_u_109:Disconnect()
                                end
                                v_u_104.gui:Destroy()
                                if v_u_107 then
                                    v_u_107:Destroy()
                                end
                                if v_u_108 then
                                    v_u_108:Destroy()
                                end
                                v_u_7 = nil
                            end
                        end
                        if v_u_102 <= v116 then
                            v_u_111()
                        end
                    end
                elseif v112 - v_u_105 >= v_u_6.SilentFallbackDelay then
                    v_u_111()
                end
                if not v_u_106 and v_u_103 < v112 - v_u_105 then
                    if v_u_110 then
                        return
                    end
                    v_u_110 = true
                    if v_u_109 then
                        v_u_109:Disconnect()
                    end
                    v_u_104.gui:Destroy()
                    if v_u_107 then
                        v_u_107:Destroy()
                    end
                    if v_u_108 then
                        v_u_108:Destroy()
                    end
                    v_u_7 = nil
                end
                return
            end
        elseif not v_u_110 then
            v_u_110 = true
            if v_u_109 then
                v_u_109:Disconnect()
            end
            v_u_104.gui:Destroy()
            if v_u_107 then
                v_u_107:Destroy()
            end
            if v_u_108 then
                v_u_108:Destroy()
            end
            v_u_7 = nil
        end
    end)
    return true, "queued"
end
local v_u_117 = {}
function v_u_5.PlayBlast(p_u_118, p119, p120) -- name: PlayBlast
    -- upvalues: (copy) v_u_6, (copy) v_u_117, (copy) v_u_3, (copy) v_u_4, (copy) v_u_1, (copy) v_u_5
    if typeof(p119) ~= "Instance" or (not p119:IsA("Sound") or p119.SoundId == "") then
        return false, "missing-blast-template"
    end
    local v121 = typeof(p_u_118) == "Instance" and p_u_118:IsA("Model")
    if v121 then
        if p_u_118 then
            v121 = p_u_118:FindFirstChild("HumanoidRootPart")
        else
            v121 = p_u_118
        end
    end
    local v_u_122
    if v121 and v121:IsDescendantOf(workspace) then
        v_u_122 = nil
    else
        if typeof(p120) ~= "Vector3" then
            return false, "missing-audio-origin"
        end
        v121 = Instance.new("Part")
        v121.Name = "GiantPotionBlast_LocalOrigin"
        v121.Size = Vector3.new(1, 1, 1)
        v121.Anchored = true
        v121.Transparency = 1
        v121.CanCollide = false
        v121.CanTouch = false
        v121.CanQuery = false
        v121.Position = p120
        v121.Parent = workspace
        v_u_122 = v121
    end
    local v_u_123 = p119:Clone()
    v_u_123.Name = "GiantPotionBlast_Local"
    v_u_123:Stop()
    v_u_123.TimePosition = 0
    v_u_123.Looped = false
    v_u_123.PlayOnRemove = false
    v_u_123.Parent = v121
    local v124 = v_u_123.PlaybackSpeed
    local v_u_125 = math.max(v124, 0.01)
    local v126 = v_u_6.SoundHitPosition
    local v127 = script:GetAttribute("BlastSpikeTime")
    if type(v127) == "number" and (v127 == v127 and math.abs(v127) ~= (1 / 0)) then
        v126 = math.clamp(v127, 0, 30)
    end
    local v128 = script:GetAttribute("ImpactDelay")
    local v129 = v126 + ((type(v128) ~= "number" or (v128 ~= v128 or math.abs(v128) == (1 / 0))) and 0 or math.clamp(v128, -1, 5)) * v_u_125
    local v_u_130 = math.max(0, v129)
    local v131 = script:GetAttribute("BlastStartTime")
    local v_u_132 = (type(v131) ~= "number" or (v131 ~= v131 or math.abs(v131) == (1 / 0))) and 0.3 or math.clamp(v131, 0, 30)
    local v_u_133 = false
    local v_u_134 = false
    local v_u_135 = nil
    local v_u_136 = nil
    local function v137() -- name: cleanup
        -- upvalues: (ref) v_u_134, (ref) v_u_117, (copy) v_u_123, (ref) v_u_135, (ref) v_u_136, (ref) v_u_122
        if not v_u_134 then
            v_u_134 = true
            v_u_117[v_u_123] = nil
            if v_u_135 then
                v_u_135:Disconnect()
            end
            if v_u_136 then
                v_u_136:Disconnect()
            end
            v_u_123:Destroy()
            if v_u_122 then
                v_u_122:Destroy()
            end
        end
    end
    v_u_117[v_u_123] = v137
    v_u_135 = v_u_123.Ended:Connect(v137)
    v_u_136 = v_u_123.Destroying:Connect(v137)
    local v138 = v_u_3
    local v139 = v_u_6.AudioLoadTimeout
    local v140 = p119.TimeLength
    v138:AddItem(v_u_123, v139 + math.max(v140, 15) + 3)
    task.delay(v_u_6.AudioLoadTimeout, function()
        -- upvalues: (ref) v_u_133, (ref) v_u_134, (ref) v_u_117, (copy) v_u_123, (ref) v_u_135, (ref) v_u_136, (ref) v_u_122
        if not v_u_133 then
            if v_u_134 then
                return
            end
            v_u_134 = true
            v_u_117[v_u_123] = nil
            if v_u_135 then
                v_u_135:Disconnect()
            end
            if v_u_136 then
                v_u_136:Disconnect()
            end
            v_u_123:Destroy()
            if v_u_122 then
                v_u_122:Destroy()
            end
        end
    end)
    task.spawn(function()
        -- upvalues: (copy) v_u_123, (ref) v_u_4, (ref) v_u_134, (ref) v_u_117, (ref) v_u_135, (ref) v_u_136, (ref) v_u_122, (ref) v_u_133, (copy) v_u_132, (copy) v_u_130, (ref) v_u_1, (ref) v_u_5, (copy) p_u_118, (copy) v_u_125, (ref) v_u_6
        if not v_u_123.IsLoaded then
            local function v141()
                -- upvalues: (ref) v_u_4, (ref) v_u_123
                v_u_4:PreloadAsync({ v_u_123 })
            end
            if not pcall(v141) then
                if not v_u_134 then
                    v_u_134 = true
                    v_u_117[v_u_123] = nil
                    if v_u_135 then
                        v_u_135:Disconnect()
                    end
                    if v_u_136 then
                        v_u_136:Disconnect()
                    end
                    v_u_123:Destroy()
                    if v_u_122 then
                        v_u_122:Destroy()
                    end
                end
            end
        end
        if v_u_134 or not (v_u_123.Parent and v_u_123.IsLoaded) then
            if not v_u_134 then
                v_u_134 = true
                v_u_117[v_u_123] = nil
                if v_u_135 then
                    v_u_135:Disconnect()
                end
                if v_u_136 then
                    v_u_136:Disconnect()
                end
                v_u_123:Destroy()
                if v_u_122 then
                    v_u_122:Destroy()
                end
            end
        else
            v_u_133 = true
            local v142 = v_u_123
            local v143 = v_u_132
            local v144 = v_u_130
            local v145 = v_u_123.TimeLength - 0.001
            local v146 = math.max(0, v145)
            v142.TimePosition = math.min(v143, v144, v146)
            local v147 = v_u_1.LocalPlayer
            if v147:FindFirstChild("Settings") and (v147.Settings:FindFirstChild("EpsilepsyMode") and v147.Settings.EpsilepsyMode.Value == false) then
                v_u_5.Play(p_u_118, v_u_123, {
                    ["HitPosition"] = v_u_130,
                    ["MaximumWait"] = v_u_130 / v_u_125 + v_u_6.MaximumWait
                })
            end
            v_u_123:Play()
            return
        end
    end)
    return true, "loading", v_u_123
end
function v_u_5.Stop() -- name: Stop
    -- upvalues: (ref) v_u_7, (copy) v_u_117
    if v_u_7 then
        v_u_7()
    end
    local v148 = {}
    for _, v149 in v_u_117 do
        table.insert(v148, v149)
    end
    for _, v150 in v148 do
        v150()
    end
end
return v_u_5
