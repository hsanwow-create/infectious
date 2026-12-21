local v_u_1 = {}
v_u_1.__index = v_u_1
local v_u_2 = game:GetService("Players").LocalPlayer
local v_u_3 = game:GetService("TweenService")
local v_u_4 = game:GetService("RunService")
local v_u_5 = require(script.CutsceneService)
local v_u_6 = require(script.CameraShaker)
v_u_1.CameraCache = {}
v_u_1.Functions = v_u_5.Functions
v_u_1.ShakePresets = v_u_6.Presets
v_u_1.DEFAULTS = {
    ["EASING_STYLE"] = nil,
    ["EASING_DIRECTION"] = nil,
    ["DURATION"] = 0,
    ["EASING_STYLE"] = Enum.EasingStyle.Quad,
    ["EASING_DIRECTION"] = Enum.EasingDirection.InOut
}
function v_u_1.Init(p7) -- name: Init
    -- upvalues: (copy) v_u_1
    if not v_u_1.CameraCache[p7] then
        if not p7 or (typeof(p7) ~= "Instance" or not p7:IsA("Camera")) then
            warn("Camera not properly defined! Function CreateCamera(camera)")
            return
        end
        local v_u_8 = {
            ["Camera"] = nil,
            ["CurrentTween"] = nil,
            ["CurrentRun"] = nil,
            ["Cutscenes"] = nil,
            ["Camera"] = p7,
            ["Cutscenes"] = {},
            ["CancelRun"] = function() -- name: CancelRun
                -- upvalues: (copy) v_u_8
                if v_u_8.CurrentRun then
                    v_u_8.CurrentRun:Disconnect()
                end
            end,
            ["CancelTween"] = function() -- name: CancelTween
                -- upvalues: (copy) v_u_8
                if v_u_8.CurrentTween then
                    v_u_8.CurrentTween:Cancel()
                end
            end
        }
        v_u_1.CameraCache[p7] = v_u_8
        local v9 = v_u_1
        setmetatable(v_u_8, v9)
    end
    return v_u_1.CameraCache[p7]
end
function v_u_1.MoveTo(p10, p11, p12, p13, p14) -- name: MoveTo
    -- upvalues: (copy) v_u_1, (copy) v_u_3
    p10:DisconnectAll()
    if p11 then
        local v15 = typeof(p11)
        if v15 == "Instance" or v15 == "CFrame" then
            if v15 == "Instance" then
                p11 = p11.CFrame or p11
            end
        else
            p11 = nil
        end
    else
        p11 = nil
    end
    local v16
    if p12 then
        if typeof(p12) == "number" then
            v16 = p12 >= 0 and p12 and p12 or p12 * -1
        else
            v16 = nil
        end
    else
        v16 = v_u_1.DEFAULTS.DURATION
    end
    if p13 then
        local v17 = typeof(p13)
        if v17 == "string" or v17 == "EnumItem" then
            if v17 == "string" then
                p13 = Enum.EasingStyle[p13] or p13
            end
        else
            p13 = nil
        end
    else
        p13 = v_u_1.DEFAULTS.EASING_STYLE
    end
    if p14 then
        local v18 = typeof(p14)
        if v18 == "string" or v18 == "EnumItem" then
            if v18 == "string" then
                p14 = Enum.EasingDirection[p14] or p14
            end
        else
            p14 = nil
        end
    else
        p14 = v_u_1.DEFAULTS.EASING_DIRECTION
    end
    if p11 and (v16 and (p13 and p14)) then
        if v16 == 0 then
            p10.Camera.CFrame = p11
        else
            p10.CurrentTween = v_u_3:Create(p10.Camera, TweenInfo.new(v16, p13, p14), {
                ["CFrame"] = p11
            })
            p10.CurrentTween:Play()
        end
    else
        warn("Check Function :MoveTo(target, duration, style, direction). Formatting Invalid.")
        return
    end
end
function v_u_1.PointTo(p19, p20, p21, p22, p23) -- name: PointTo
    -- upvalues: (copy) v_u_1, (copy) v_u_3
    p19:DisconnectAll()
    if p20 then
        local v24 = typeof(p20)
        if v24 == "Instance" or v24 == "CFrame" then
            if v24 == "Instance" then
                p20 = p20.CFrame or p20
            end
        else
            p20 = nil
        end
    else
        p20 = nil
    end
    local v25
    if p21 then
        if typeof(p21) == "number" then
            v25 = p21 >= 0 and p21 and p21 or p21 * -1
        else
            v25 = nil
        end
    else
        v25 = v_u_1.DEFAULTS.DURATION
    end
    if p22 then
        local v26 = typeof(p22)
        if v26 == "string" or v26 == "EnumItem" then
            if v26 == "string" then
                p22 = Enum.EasingStyle[p22] or p22
            end
        else
            p22 = nil
        end
    else
        p22 = v_u_1.DEFAULTS.EASING_STYLE
    end
    if p23 then
        local v27 = typeof(p23)
        if v27 == "string" or v27 == "EnumItem" then
            if v27 == "string" then
                p23 = Enum.EasingDirection[p23] or p23
            end
        else
            p23 = nil
        end
    else
        p23 = v_u_1.DEFAULTS.EASING_DIRECTION
    end
    if p20 and (v25 and (p22 and p23)) then
        local v28 = p19.Camera.CFrame
        if v25 == 0 then
            p19.Camera.CFrame = CFrame.new(v28.Position, p20.Position)
        else
            p19.CurrentTween = v_u_3:Create(p19.Camera, TweenInfo.new(v25, p22, p23), {
                ["CFrame"] = CFrame.new(v28.Position, p20.Position)
            })
            p19.CurrentTween:Play()
        end
    else
        warn("Check Function :PointTo(target, duration, style, direction). Formatting Invalid.")
        return
    end
end
function v_u_1.Follow(p_u_29, p_u_30) -- name: Follow
    -- upvalues: (copy) v_u_4
    p_u_29:DisconnectAll()
    if typeof(p_u_30) == "Instance" or p_u_30:IsA("BasePart") then
        local v_u_31 = p_u_29.Camera.CFrame
        p_u_29.CurrentRun = v_u_4.RenderStepped:Connect(function()
            -- upvalues: (copy) p_u_30, (copy) p_u_29, (copy) v_u_31
            if not (p_u_30 and p_u_30.Parent) then
                p_u_29.CurrentRun:Disconnect()
            end
            p_u_29.Camera.CFrame = CFrame.new(v_u_31.Position, p_u_30.Position)
        end)
    else
        warn("Target must be instance. Function :Follow(target)")
    end
end
function v_u_1.Lock(p_u_32, p_u_33) -- name: Lock
    -- upvalues: (copy) v_u_4
    p_u_32.CancelRun()
    if typeof(p_u_33) == "Instance" or p_u_33:IsA("BasePart") then
        p_u_32.CurrentRun = v_u_4.RenderStepped:Connect(function()
            -- upvalues: (copy) p_u_33, (copy) p_u_32
            if not (p_u_33 and p_u_33.Parent) then
                p_u_32.CurrentRun:Disconnect()
            end
            p_u_32.Camera.CFrame = p_u_33.CFrame
        end)
    else
        warn("Target must be instance. Function :Follow(target)")
    end
end
function v_u_1.SetFOV(p34, p35, p36, p37, p38) -- name: SetFOV
    -- upvalues: (copy) v_u_1, (copy) v_u_3
    if p34.FOVTween then
        p34.FOVTween:Cancel()
    end
    local v39
    if p36 then
        if typeof(p36) == "number" then
            v39 = p36 >= 0 and p36 and p36 or p36 * -1
        else
            v39 = nil
        end
    else
        v39 = v_u_1.DEFAULTS.DURATION
    end
    if p37 then
        local v40 = typeof(p37)
        if v40 == "string" or v40 == "EnumItem" then
            if v40 == "string" then
                p37 = Enum.EasingStyle[p37] or p37
            end
        else
            p37 = nil
        end
    else
        p37 = v_u_1.DEFAULTS.EASING_STYLE
    end
    if p38 then
        local v41 = typeof(p38)
        if v41 == "string" or v41 == "EnumItem" then
            if v41 == "string" then
                p38 = Enum.EasingDirection[p38] or p38
            end
        else
            p38 = nil
        end
    else
        p38 = v_u_1.DEFAULTS.EASING_DIRECTION
    end
    if v39 and (p37 and p38) then
        if typeof(p35) == "number" then
            if v39 == 0 then
                p34.Camera.FieldOfView = p35
            else
                p34.FOVTween = v_u_3:Create(p34.Camera, TweenInfo.new(v39, p37, p38), {
                    ["FieldOfView"] = p35
                })
                p34.FOVTween:Play()
            end
        else
            warn("FOV must be a number. Function :SetFOV(fov, duration, style, direction)")
            return
        end
    else
        warn("Check Function :SetFOV(fov, duration, style, direction). Formatting Invalid.")
        return
    end
end
function v_u_1.FocusOnPlayer(p_u_42, p_u_43) -- name: FocusOnPlayer
    -- upvalues: (copy) v_u_2, (copy) v_u_4
    p_u_42:DisconnectAll()
    p_u_42.Camera.CameraType = Enum.CameraType.Custom
    if p_u_43 and (typeof(p_u_43) == "Instance" and p_u_43:IsA("Player")) then
        if p_u_43 == v_u_2 then
            p_u_42.Camera.CameraSubject = (v_u_2.Character or v_u_2.CharacterAdded:Wait()):WaitForChild("Humanoid")
        else
            local v_u_44 = tick()
            p_u_42.CurrentRun = v_u_4.Heartbeat:Connect(function()
                -- upvalues: (ref) v_u_44, (copy) p_u_43, (copy) p_u_42
                if tick() - v_u_44 > 0.1 then
                    v_u_44 = tick()
                    if not (p_u_43 and p_u_43.Parent) then
                        p_u_42.CurrentRun:Disconnect()
                        p_u_42:Reset()
                        return
                    end
                    local v45 = p_u_43.Character
                    if v45 and v45:FindFirstChild("Humanoid") then
                        p_u_42.Camera.CameraSubject = v45.Humanoid
                    end
                end
            end)
        end
    else
        p_u_42:Reset()
        return
    end
end
function v_u_1.FocusOnPart(p46, p47) -- name: FocusOnPart
    p46:DisconnectAll()
    if p47 and (typeof(p47) == "Instance" and p47:IsA("BasePart")) then
        p46.Camera.CameraType = Enum.CameraType.Custom
        p46.Camera.CameraSubject = p47
    else
        warn("Part must be a BasePart. Function :FocusOnPart(part).")
    end
end
function v_u_1.Rotate(p_u_48, p49, p50, ...) -- name: Rotate
    -- upvalues: (copy) v_u_4
    p_u_48:DisconnectAll()
    local v51 = p49
    if v51 then
        local v52 = typeof(v51)
        if v52 == "Instance" or v52 == "CFrame" then
            if v52 == "Instance" then
                v51 = v51.CFrame or v51
            end
        else
            v51 = nil
        end
    else
        v51 = nil
    end
    local v_u_53 = v51 or (p_u_48.Camera.CFrame or v51)
    local v54 = (not p50 or (typeof(p50) ~= "number" or not p50)) and 1 or p50
    local v55 = { ... }
    local v56 = {
        ["X"] = (table.find(v55, "X") or table.find(v55, "x")) and (3.141592653589793 / (1000 / v54) or 0) or 0,
        ["Y"] = (table.find(v55, "Y") or table.find(v55, "y")) and (3.141592653589793 / (1000 / v54) or 0) or 0,
        ["Z"] = (table.find(v55, "Z") or table.find(v55, "z")) and (3.141592653589793 / (1000 / v54) or 0) or 0
    }
    local v_u_57 = v56 == {} and {
        ["Y"] = 3.141592653589793 / (1000 / v54)
    } or v56
    local v_u_58 = 1
    p_u_48.CurrentRun = v_u_4.RenderStepped:Connect(function()
        -- upvalues: (copy) p_u_48, (ref) v_u_53, (ref) v_u_57, (ref) v_u_58
        p_u_48.Camera.CFrame = v_u_53 * CFrame.Angles(v_u_57.X * v_u_58, v_u_57.Y * v_u_58, v_u_57.Z * v_u_58)
        v_u_58 = v_u_58 + 1
    end)
end
function v_u_1.Orbit(p_u_59, p60, p61, p62, p63, ...) -- name: Orbit
    -- upvalues: (copy) v_u_4
    p_u_59:DisconnectAll()
    local v64 = p60
    if v64 then
        local v65 = typeof(v64)
        if v65 == "Instance" or v65 == "CFrame" then
            if v65 == "Instance" then
                v64 = v64.CFrame or v64
            end
        else
            v64 = nil
        end
    else
        v64 = nil
    end
    local v_u_66 = v64 or (p_u_59.Camera.CFrame or v64)
    local v67 = (not p61 or (typeof(p61) ~= "number" or not p61)) and 1 or p61
    local v68 = (not p62 or (typeof(p62) ~= "number" or not p62)) and 0 or p62
    local v69 = (not p63 or (typeof(p63) ~= "number" or not p63)) and 0 or p63
    local v70 = { ... }
    local v71 = {
        ["X"] = (table.find(v70, "X") or table.find(v70, "x")) and (3.141592653589793 / (1000 / v67) or 0) or 0,
        ["Y"] = (table.find(v70, "Y") or table.find(v70, "y")) and (3.141592653589793 / (1000 / v67) or 0) or 0,
        ["Z"] = (table.find(v70, "Z") or table.find(v70, "z")) and (3.141592653589793 / (1000 / v67) or 0) or 0
    }
    local v_u_72 = v71 == {} and {
        ["Y"] = 3.141592653589793 / (1000 / v67)
    } or v71
    local v_u_73 = 1
    local v_u_74 = CFrame.new(0, v69, -v68)
    p_u_59.CurrentRun = v_u_4.RenderStepped:Connect(function()
        -- upvalues: (ref) v_u_72, (ref) v_u_73, (copy) p_u_59, (ref) v_u_66, (copy) v_u_74
        local v75 = CFrame.Angles(v_u_72.X * v_u_73, v_u_72.Y * v_u_73, v_u_72.Z * v_u_73)
        p_u_59.Camera.CFrame = CFrame.new((v_u_66 * v75 * v_u_74).Position, v_u_66.Position)
        v_u_73 = v_u_73 + 1
    end)
end
function v_u_1.DisconnectAll(p76) -- name: DisconnectAll
    for _, v77 in ipairs(p76.Cutscenes) do
        v77.CutsceneObject:Cancel()
    end
    p76.CancelRun()
    p76.CancelTween()
    p76.Camera.CameraType = Enum.CameraType.Scriptable
    wait()
end
function v_u_1.Reset(p78) -- name: Reset
    -- upvalues: (copy) v_u_2
    p78:FocusOnPlayer(v_u_2)
end
function v_u_1.CreateShake(p_u_79) -- name: CreateShake
    -- upvalues: (copy) v_u_6
    if not p_u_79.Shaker then
        p_u_79.Shaker = v_u_6.new(Enum.RenderPriority.Camera.Value, function(p80)
            -- upvalues: (copy) p_u_79
            local v81 = p_u_79.Camera
            v81.CFrame = v81.CFrame * p80
        end)
        p_u_79.Shaker:Start()
    end
    return p_u_79.Shaker
end
local v_u_82 = {}
v_u_82.__index = v_u_82
function v_u_1.CreateCutscene(p83, ...) -- name: CreateCutscene
    -- upvalues: (copy) v_u_5, (copy) v_u_82
    local v84 = {}
    local v85 = v_u_5:Create(...)
    v84.CutsceneObject = v85
    v84.Completed = v85.Completed
    local v86 = v_u_82
    setmetatable(v84, v86)
    local v87 = p83.Cutscenes
    table.insert(v87, v84)
    return v85
end
function v_u_82.Play(p88) -- name: Play
    -- upvalues: (copy) v_u_1
    v_u_1.Camera:DisconnectAll()
    p88.CutsceneObject:Play()
end
function v_u_82.Pause(p89, ...) -- name: Pause
    p89.CutsceneObject:Pause(...)
end
function v_u_82.Resume(p90) -- name: Resume
    p90.CutsceneObject:Resume()
end
function v_u_82.Cancel(p91) -- name: Cancel
    p91.CutsceneObject:Cancel()
end
return v_u_1
