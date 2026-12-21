local v_u_1 = {
    ["Settings"] = {
        ["AddCutscenesToQueue"] = false
    }
}
local v_u_2 = {}
local v_u_3 = require(script.KIIS)
local v_u_4 = game.Players.LocalPlayer
local v_u_5 = require(v_u_4:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule").CameraModule.ZoomController)
local v_u_6 = require(v_u_4.PlayerScripts.PlayerModule):GetControls()
local v_u_7 = require(script.EasingFunctions)
local v_u_8 = game:GetService("RunService")
local v_u_9 = game.StarterGui
local v_u_10 = workspace.CurrentCamera
local v_u_11 = os.clock
local v_u_12 = false
v_u_1.char = nil
v_u_1.rootPart = nil
if not v_u_1.CharacterLoaded then
    v_u_1.CharacterLoaded = true
    local v13 = v_u_4.Character or v_u_4.CharacterAdded:Wait()
    v_u_1.char = v13
    v_u_1.rootPart = v13:WaitForChild("HumanoidRootPart")
    v_u_4.CharacterAdded:Connect(function(p14) -- name: characterAdded
        -- upvalues: (copy) v_u_1
        v_u_1.char = p14
        v_u_1.rootPart = p14:WaitForChild("HumanoidRootPart")
    end)
end
local v_u_15 = {}
v_u_15.__index = v_u_15
v_u_15.ClassName = "Signal"
function v_u_15.new() -- name: new
    -- upvalues: (copy) v_u_15, (copy) v_u_3
    local v16 = v_u_15
    local v17 = setmetatable({}, v16)
    v17._argData = nil
    v17._argCount = nil
    v17._KIISBindable = v_u_3.new()
    return v17
end
function v_u_15.Fire(p18, ...) -- name: Fire
    p18._argData = { ... }
    p18._argCount = select("#", ...)
    p18._KIISBindable:Fire()
    p18._argData = nil
    p18._argCount = nil
end
function v_u_15.Connect(p_u_19, p_u_20) -- name: Connect
    if type(p_u_20) ~= "function" then
        error(("connect(%s)"):format((typeof(p_u_20))), 2)
    end
    return p_u_19._KIISBindable:Connect(function()
        -- upvalues: (copy) p_u_20, (copy) p_u_19
        local v21 = p_u_20
        local v22 = p_u_19._argData
        local v23 = p_u_19._argCount
        v21(unpack(v22, 1, v23))
    end)
end
function v_u_15.Wait(p_u_24) -- name: Wait
    if not p_u_24._bindableEvent then
        p_u_24._bindableEvent = Instance.new("BindableEvent")
        p_u_24._KIISBindable:Connect(function()
            -- upvalues: (copy) p_u_24
            if p_u_24._bindableEvent then
                p_u_24._bindableEvent:Fire()
            end
        end)
    end
    p_u_24._bindableEvent.Event:Wait()
    local v25 = p_u_24._argData
    assert(v25, "Missing arg data, likely due to :TweenSize/Position corrupting threadrefs.")
    local v26 = p_u_24._argData
    local v27 = p_u_24._argCount
    return unpack(v26, 1, v27)
end
function v_u_15.Destroy(p28) -- name: Destroy
    if p28._bindableEvent then
        p28._bindableEvent:Destroy()
    end
    if p28._KIISBindable and not p28._KIISBindable.Destroyed then
        p28._KIISBindable:Destroy()
    end
    p28._argData = nil
    p28._argCount = nil
end
local function v_u_39(p29) -- name: getPoints
    local v30 = p29:GetChildren()
    table.sort(v30, function(p31, p32)
        local v33 = p31.Name
        local v34 = tonumber(v33)
        local v35 = p32.Name
        return v34 < tonumber(v35)
    end)
    local v36 = {}
    for _, v37 in pairs(v30) do
        local v38 = v37.CFrame
        table.insert(v36, v38)
    end
    return v36
end
local function v_u_45(p40, p41) -- name: getCF
    while true do
        local v42 = {}
        for v43, v44 in ipairs(p40) do
            if v43 == 1 then
                continue
            end
            v42[v43 - 1] = p40[v43 - 1]:Lerp(v44, p41)
        end
        if #v42 == 1 then
            return v42[1]
        end
        p40 = v42
    end
end
local function v_u_46() -- name: getCoreGuisEnabled
    -- upvalues: (copy) v_u_9
    return {
        ["Backpack"] = v_u_9:GetCoreGuiEnabled(Enum.CoreGuiType.Backpack),
        ["Chat"] = v_u_9:GetCoreGuiEnabled(Enum.CoreGuiType.Chat),
        ["EmotesMenu"] = v_u_9:GetCoreGuiEnabled(Enum.CoreGuiType.EmotesMenu),
        ["Health"] = v_u_9:GetCoreGuiEnabled(Enum.CoreGuiType.Health),
        ["PlayerList"] = v_u_9:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList)
    }
end
v_u_1.Functions = {
    ["DisableControls"] = "DisableControls",
    ["StartFromCurrentCamera"] = "StartFromCurrentCamera",
    ["EndWithCurrentCamera"] = "EndWithCurrentCamera",
    ["EndWithDefaultCamera"] = "EndWithDefaultCamera",
    ["YieldAfterCutscene"] = "YieldAfterCutscene",
    ["FreezeCharacter"] = "FreezeCharacter",
    ["CustomCamera"] = "CustomCamera"
}
function v_u_1.Create(_, p_u_47, p_u_48, ...) -- name: Create
    -- upvalues: (copy) v_u_15, (copy) v_u_39, (ref) v_u_10, (copy) v_u_6, (copy) v_u_1, (copy) v_u_4, (copy) v_u_5, (copy) v_u_7, (ref) v_u_12, (copy) v_u_46, (copy) v_u_9, (copy) v_u_11, (copy) v_u_8, (copy) v_u_45, (copy) v_u_2
    assert(p_u_47, "Argument 1 (points) missing or nil")
    assert(p_u_48, "Argument 2 (duration) missing or nil")
    local v_u_49 = {}
    local v_u_50 = { ... }
    local v_u_51 = 0
    local v_u_52 = nil
    local v_u_53 = nil
    local v_u_54 = nil
    local v_u_55 = nil
    local v_u_56 = nil
    local v_u_57 = nil
    v_u_49.Completed = v_u_15.new()
    v_u_49.PlaybackState = Enum.PlaybackState.Begin
    v_u_49.Progress = 0
    if typeof(p_u_47) == "Instance" then
        local v58 = typeof(p_u_47) ~= "table"
        assert(v58, "Argument 1 (points) not an instance or table")
        p_u_47 = v_u_39(p_u_47)
    end
    local v_u_78 = {
        ["Start"] = {
            { "CustomCamera", function(p59)
                    -- upvalues: (ref) v_u_10, (ref) v_u_55
                    assert(p59, "CustomCamera Argument 1 missing or nil")
                    v_u_10 = p59
                    v_u_55 = true
                end },
            { "DisableControls", function()
                    -- upvalues: (ref) v_u_6
                    v_u_6:Disable()
                end },
            { "FreezeCharacter", function(p60)
                    -- upvalues: (ref) v_u_1
                    if p60 ~= false then
                        for _, v61 in pairs(v_u_1.char.Humanoid.Animator:GetPlayingAnimationTracks()) do
                            v61:Stop()
                        end
                    end
                    v_u_1.rootPart.Anchored = true
                end },
            { "StartFromCurrentCamera", function()
                    -- upvalues: (ref) v_u_56, (ref) v_u_10
                    local v62 = v_u_56
                    local v63 = v_u_10.CFrame
                    table.insert(v62, 1, v63)
                end },
            { "EndWithCurrentCamera", function()
                    -- upvalues: (ref) v_u_56, (ref) v_u_10
                    local v64 = v_u_56
                    local v65 = v_u_10.CFrame
                    table.insert(v64, v65)
                end },
            { "EndWithDefaultCamera", function(p66)
                    -- upvalues: (ref) v_u_4, (ref) v_u_5, (ref) v_u_1, (ref) v_u_56
                    local v67 = 12.5
                    if p66 == false then
                        local v68 = v_u_4.CameraMinZoomDistance
                        local v69 = v_u_4.CameraMaxZoomDistance
                        v_u_4.CameraMaxZoomDistance = v67
                        v_u_4.CameraMinZoomDistance = v67
                        wait()
                        v_u_4.CameraMaxZoomDistance = v69
                        v_u_4.CameraMinZoomDistance = v68
                    else
                        v67 = v_u_5.GetZoomRadius()
                    end
                    local v70 = CFrame.new(0, v67 / 2.639783059671599, v67 / 1.035276097119764)
                    local v71 = v_u_1.rootPart.CFrame.Position
                    local v72 = v_u_1.rootPart.Size.Y / 2 + 0.5
                    local v73 = v71 + Vector3.new(0, v72, 0)
                    local v74 = (v_u_1.rootPart.CFrame * v70).Position
                    local v75 = v_u_56
                    local v76 = CFrame.lookAt
                    table.insert(v75, v76(v74, v73))
                end }
        },
        ["End"] = {
            { "YieldAfterCutscene", function(p77)
                    assert(p77, "YieldAfterCutscene Argument 1 missing or nil")
                    wait(p77)
                end },
            { "DisableControls", function()
                    -- upvalues: (ref) v_u_6
                    v_u_6:Enable(true)
                end },
            { "FreezeCharacter", function()
                    -- upvalues: (ref) v_u_1
                    v_u_1.rootPart.Anchored = false
                end },
            { "CustomCamera", function()
                    -- upvalues: (ref) v_u_10, (ref) v_u_54
                    v_u_10.CameraType = v_u_54
                    v_u_10 = workspace.CurrentCamera
                end }
        }
    }
    local v_u_79 = v_u_7.Linear
    local v80 = nil
    local v81 = "In"
    for _, v82 in pairs(v_u_50) do
        if v_u_7[v82] then
            v_u_79 = v_u_7[v82]
        else
            if typeof(v82) ~= "EnumItem" then
                continue
            end
            if v82.EnumType == Enum.EasingDirection then
                v81 = v82.Name
            else
                if v82.EnumType ~= Enum.EasingStyle then
                    continue
                end
                v80 = v82.Name
            end
        end
    end
    if v80 then
        local v83 = v_u_7[v81 .. v80]
        local v84 = "EasingFunction " .. v81 .. v80 .. " not found"
        assert(v83, v84)
        v_u_79 = v_u_7[v81 .. v80]
    end
    local function v_u_88(p85, p86) -- name: checkNext
        -- upvalues: (copy) v_u_50, (copy) v_u_88
        local v87 = v_u_50[p86 + 1]
        if (v87 or v87 == false) and (typeof(v87) ~= "string" and typeof(v87) ~= "EnumItem") then
            table.insert(p85, v87)
            v_u_88(p85, p86 + 1)
        end
    end
    local function v_u_94(p89) -- name: callSpecialFunctions
        -- upvalues: (copy) v_u_78, (copy) v_u_50, (copy) v_u_88
        for _, v90 in ipairs(v_u_78[p89]) do
            local v91 = table.find(v_u_50, v90[1])
            if not v91 then
                continue
            end
            local v92 = {}
            local v93 = v_u_50[v91 + 1]
            if (v93 or v93 == false) and (typeof(v93) ~= "string" and typeof(v93) ~= "EnumItem") then
                table.insert(v92, v93)
                v_u_88(v92, v91 + 1)
            end
            if #v92 == 0 then
                v90[2]()
            else
                v90[2](unpack(v92))
            end
        end
    end
    function v_u_49.Play(p95) -- name: Play
        -- upvalues: (ref) v_u_12, (ref) v_u_55, (ref) v_u_56, (ref) p_u_47, (ref) v_u_57, (ref) v_u_46, (ref) v_u_9, (copy) v_u_94, (ref) v_u_51, (copy) v_u_49, (ref) v_u_54, (ref) v_u_10, (ref) v_u_53, (ref) v_u_11, (ref) v_u_8, (ref) v_u_52, (copy) p_u_48, (ref) v_u_45, (ref) v_u_79, (ref) v_u_2, (ref) v_u_1
        if v_u_12 == false then
            v_u_12 = true
            v_u_55 = false
            local v96 = {}
            local v97 = p_u_47
            __set_list(v96, 1, {unpack(v97)})
            v_u_56 = v96
            v_u_57 = v_u_46()
            v_u_9:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
            v_u_94("Start")
            local v98 = #v_u_56 > 1
            assert(v98, "More than one point is required")
            v_u_51 = 0
            v_u_49.PlaybackState = Enum.PlaybackState.Playing
            v_u_54 = v_u_10.CameraType
            v_u_10.CameraType = Enum.CameraType.Scriptable
            v_u_53 = v_u_11()
            v_u_8:BindToRenderStep("Cutscene", Enum.RenderPriority.Camera.Value, function()
                -- upvalues: (ref) v_u_52, (ref) v_u_11, (ref) v_u_53, (ref) p_u_48, (ref) v_u_10, (ref) v_u_45, (ref) v_u_56, (ref) v_u_79, (ref) v_u_49, (ref) v_u_8, (ref) v_u_94, (ref) v_u_12, (ref) v_u_55, (ref) v_u_54, (ref) v_u_2, (ref) v_u_57, (ref) v_u_9
                v_u_52 = v_u_11() - v_u_53
                if v_u_52 <= p_u_48 then
                    v_u_10.CFrame = v_u_45(v_u_56, v_u_79(v_u_52, 0, 1, p_u_48))
                    v_u_49.Progress = v_u_52 / p_u_48
                    return
                else
                    v_u_8:UnbindFromRenderStep("Cutscene")
                    v_u_49.Progress = 1
                    v_u_94("End")
                    v_u_12 = false
                    v_u_49.PlaybackState = Enum.PlaybackState.Completed
                    v_u_49.Completed:Fire(Enum.PlaybackState.Completed)
                    if not v_u_55 then
                        v_u_10.CameraType = v_u_54
                    end
                    if #v_u_2 > 0 then
                        v_u_2[1]:Play()
                        table.remove(v_u_2, 1)
                    else
                        for v99, v100 in pairs(v_u_57) do
                            if not v100 then
                                continue
                            end
                            v_u_9:SetCoreGuiEnabled(Enum.CoreGuiType[v99], true)
                        end
                    end
                end
            end)
            return
        elseif v_u_1.Settings.AddCutscenesToQueue then
            local v101 = v_u_2
            table.insert(v101, p95)
        else
            warn("Error while calling :Play() - A cutscene was already playing")
        end
    end
    function v_u_49.Pause(p102, p103) -- name: Pause
        -- upvalues: (ref) v_u_12, (ref) v_u_8, (ref) v_u_51, (ref) v_u_52, (copy) v_u_49
        if v_u_12 then
            v_u_8:UnbindFromRenderStep("Cutscene")
            v_u_12 = false
            v_u_51 = v_u_52
            v_u_49.PlaybackState = Enum.PlaybackState.Paused
            if p103 then
                wait(p103)
                p102:Resume()
                return
            end
        else
            warn("Error while calling :Pause() - There was no cutscene playing")
        end
    end
    function v_u_49.Resume(_) -- name: Resume
        -- upvalues: (ref) v_u_12, (ref) v_u_51, (copy) v_u_49, (ref) v_u_10, (ref) v_u_53, (ref) v_u_11, (ref) v_u_8, (ref) v_u_52, (copy) p_u_48, (ref) v_u_45, (ref) v_u_56, (ref) v_u_79, (copy) v_u_94, (ref) v_u_55, (ref) v_u_54, (ref) v_u_2, (ref) v_u_57, (ref) v_u_9
        if v_u_12 == false then
            if v_u_51 == 0 then
                warn("Error while calling :Resume() - The cutscene isn\'t paused, use :Play() if you want to start it")
            else
                v_u_12 = true
                v_u_49.PlaybackState = Enum.PlaybackState.Playing
                v_u_10.CameraType = Enum.CameraType.Scriptable
                v_u_53 = v_u_11() - v_u_51
                v_u_8:BindToRenderStep("Cutscene", Enum.RenderPriority.Camera.Value, function()
                    -- upvalues: (ref) v_u_52, (ref) v_u_11, (ref) v_u_53, (ref) p_u_48, (ref) v_u_10, (ref) v_u_45, (ref) v_u_56, (ref) v_u_79, (ref) v_u_49, (ref) v_u_8, (ref) v_u_94, (ref) v_u_12, (ref) v_u_55, (ref) v_u_54, (ref) v_u_2, (ref) v_u_57, (ref) v_u_9
                    v_u_52 = v_u_11() - v_u_53
                    if v_u_52 <= p_u_48 then
                        v_u_10.CFrame = v_u_45(v_u_56, v_u_79(v_u_52, 0, 1, p_u_48))
                        v_u_49.Progress = v_u_52 / p_u_48
                        return
                    else
                        v_u_8:UnbindFromRenderStep("Cutscene")
                        v_u_49.Progress = 1
                        v_u_94("End")
                        v_u_12 = false
                        v_u_49.PlaybackState = Enum.PlaybackState.Completed
                        v_u_49.Completed:Fire(Enum.PlaybackState.Completed)
                        if not v_u_55 then
                            v_u_10.CameraType = v_u_54
                        end
                        if #v_u_2 > 0 then
                            v_u_2[1]:Play()
                            table.remove(v_u_2, 1)
                        else
                            for v104, v105 in pairs(v_u_57) do
                                if not v105 then
                                    continue
                                end
                                v_u_9:SetCoreGuiEnabled(Enum.CoreGuiType[v104], true)
                            end
                        end
                    end
                end)
            end
        else
            warn("Error while calling :Resume() - The cutscene was already playing")
            return
        end
    end
    function v_u_49.Cancel(_) -- name: Cancel
        -- upvalues: (ref) v_u_12, (ref) v_u_8, (ref) v_u_10, (ref) v_u_54, (copy) v_u_49
        if v_u_12 then
            v_u_8:UnbindFromRenderStep("Cutscene")
            v_u_12 = false
            v_u_10.CameraType = v_u_54
            v_u_49.PlaybackState = Enum.PlaybackState.Cancelled
            v_u_49.Completed:Fire(Enum.PlaybackState.Cancelled)
        else
            warn("Error while calling :Cancel() - There was no cutscene playing")
        end
    end
    return v_u_49
end
return v_u_1
