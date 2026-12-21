local v_u_1 = game.Players.LocalPlayer
local v2 = game.ReplicatedStorage:WaitForChild("RemoteEvent"):WaitForChild("InfectionClient")
game:GetService("RunService")
local v_u_3 = {}
local v_u_4 = {}
local function v_u_39(p_u_5) -- name: runScan
    -- upvalues: (copy) v_u_4, (copy) v_u_3
    local v_u_6 = {}
    if p_u_5.Character then
        local v_u_7 = p_u_5.Character:FindFirstChild("Torso")
        if v_u_7 and v_u_7:IsA("BasePart") then
            local v_u_8 = Instance.new("BoxHandleAdornment")
            v_u_8.Name = "TrackerBox"
            if p_u_5.Team == game.Teams.Smiling then
                v_u_8.Color3 = Color3.fromRGB(255, 255, 255)
            else
                v_u_8.Color3 = Color3.fromRGB(255, 128, 0)
            end
            v_u_8.Adornee = v_u_7
            v_u_8.ZIndex = 1
            v_u_8.AlwaysOnTop = true
            v_u_8.Size = v_u_7.Size
            v_u_8.Transparency = 0.6
            local v_u_11 = v_u_7:GetPropertyChangedSignal("Transparency"):Connect(function()
                -- upvalues: (copy) v_u_8, (copy) v_u_7
                local v9 = v_u_8
                local v10 = v_u_7.Transparency
                v9.Transparency = math.max(v10, 0.6)
            end)
            v_u_7.Destroying:Once(function()
                -- upvalues: (ref) v_u_11
                if v_u_11 then
                    v_u_11:Disconnect()
                    v_u_11 = nil
                end
            end)
            v_u_8.Parent = v_u_7
            game.CollectionService:AddTag(v_u_8, "XRay")
            local v12 = v_u_4
            table.insert(v12, v_u_8)
            table.insert(v_u_6, v_u_8)
        end
    end
    local v21 = p_u_5.CharacterAdded:Connect(function()
        -- upvalues: (copy) p_u_5, (ref) v_u_4, (copy) v_u_6
        local v13 = tick()
        repeat
            wait()
        until p_u_5.Character and p_u_5.Character:FindFirstChild("Torso") or tick() - v13 > 3
        if p_u_5 and p_u_5.Character then
            local v_u_14 = p_u_5.Character:FindFirstChild("Torso")
            if v_u_14 and v_u_14:IsA("BasePart") then
                local v_u_15 = Instance.new("BoxHandleAdornment")
                v_u_15.Name = "TrackerBox"
                if p_u_5.Team == game.Teams.Smiling then
                    v_u_15.Color3 = Color3.fromRGB(255, 255, 255)
                else
                    v_u_15.Color3 = Color3.fromRGB(255, 128, 0)
                end
                v_u_15.Adornee = v_u_14
                v_u_15.ZIndex = 1
                v_u_15.AlwaysOnTop = true
                v_u_15.Size = v_u_14.Size
                v_u_15.Transparency = 0.6
                local v_u_18 = v_u_14:GetPropertyChangedSignal("Transparency"):Connect(function()
                    -- upvalues: (copy) v_u_15, (copy) v_u_14
                    local v16 = v_u_15
                    local v17 = v_u_14.Transparency
                    v16.Transparency = math.max(v17, 0.6)
                end)
                v_u_14.Destroying:Once(function()
                    -- upvalues: (ref) v_u_18
                    if v_u_18 then
                        v_u_18:Disconnect()
                        v_u_18 = nil
                    end
                end)
                v_u_15.Parent = v_u_14
                game.CollectionService:AddTag(v_u_15, "XRay")
                local v19 = v_u_4
                table.insert(v19, v_u_15)
                local v20 = v_u_6
                table.insert(v20, v_u_15)
            end
        end
    end)
    local v22 = v_u_3
    table.insert(v22, v21)
    local v37 = p_u_5:GetPropertyChangedSignal("Team"):Connect(function()
        -- upvalues: (copy) p_u_5, (ref) v_u_4, (copy) v_u_6
        if p_u_5.Team == game.Teams.Smiling then
            local v_u_23 = p_u_5.Character:FindFirstChild("Torso")
            if v_u_23 and v_u_23:IsA("BasePart") then
                if not v_u_23:FindFirstChild("TrackerBox") then
                    local v_u_24 = Instance.new("BoxHandleAdornment")
                    v_u_24.Name = "TrackerBox"
                    v_u_24.Color3 = Color3.fromRGB(255, 255, 255)
                    v_u_24.Adornee = v_u_23
                    v_u_24.ZIndex = 1
                    v_u_24.AlwaysOnTop = true
                    v_u_24.Size = v_u_23.Size
                    v_u_24.Transparency = 0.6
                    local v_u_27 = v_u_23:GetPropertyChangedSignal("Transparency"):Connect(function()
                        -- upvalues: (copy) v_u_24, (copy) v_u_23
                        local v25 = v_u_24
                        local v26 = v_u_23.Transparency
                        v25.Transparency = math.max(v26, 0.6)
                    end)
                    v_u_23.Destroying:Once(function()
                        -- upvalues: (ref) v_u_27
                        if v_u_27 then
                            v_u_27:Disconnect()
                            v_u_27 = nil
                        end
                    end)
                    v_u_24.Parent = v_u_23
                    game.CollectionService:AddTag(v_u_24, "XRay")
                    local v28 = v_u_4
                    table.insert(v28, v_u_24)
                    local v29 = v_u_6
                    table.insert(v29, v_u_24)
                    return
                end
                if v_u_23:FindFirstChild("TrackerBox") then
                    v_u_23.TrackerBox.Color3 = Color3.fromRGB(255, 255, 255)
                    return
                end
            end
        elseif p_u_5.Team == game.Teams.Human and p_u_5.Character then
            local v_u_30 = p_u_5.Character:FindFirstChild("Torso")
            if v_u_30 and v_u_30:IsA("BasePart") then
                if not v_u_30:FindFirstChild("TrackerBox") then
                    local v_u_31 = Instance.new("BoxHandleAdornment")
                    v_u_31.Name = "TrackerBox"
                    v_u_31.Color3 = Color3.fromRGB(255, 128, 0)
                    v_u_31.Adornee = v_u_30
                    v_u_31.ZIndex = 1
                    v_u_31.AlwaysOnTop = true
                    v_u_31.Size = v_u_30.Size
                    v_u_31.Transparency = 0.6
                    local v_u_34 = v_u_30:GetPropertyChangedSignal("Transparency"):Connect(function()
                        -- upvalues: (copy) v_u_31, (copy) v_u_30
                        local v32 = v_u_31
                        local v33 = v_u_30.Transparency
                        v32.Transparency = math.max(v33, 0.6)
                    end)
                    v_u_30.Destroying:Once(function()
                        -- upvalues: (ref) v_u_34
                        if v_u_34 then
                            v_u_34:Disconnect()
                            v_u_34 = nil
                        end
                    end)
                    v_u_31.Parent = v_u_30
                    game.CollectionService:AddTag(v_u_31, "XRay")
                    local v35 = v_u_4
                    table.insert(v35, v_u_31)
                    local v36 = v_u_6
                    table.insert(v36, v_u_31)
                    return
                end
                if v_u_30:FindFirstChild("TrackerBox") then
                    v_u_30.TrackerBox.Color3 = Color3.fromRGB(255, 128, 0)
                end
            end
        end
    end)
    local v38 = v_u_3
    table.insert(v38, v37)
end
local function v_u_43() -- name: reset
    -- upvalues: (copy) v_u_3, (copy) v_u_4
    for _, v40 in pairs(v_u_3) do
        if not v40 then
            continue
        end
        v40:Disconnect()
    end
    for _, v41 in pairs(v_u_4) do
        if not v41 then
            continue
        end
        v41:Destroy()
    end
    for _, v42 in pairs(game.CollectionService:GetTagged("XRay")) do
        v42:Destroy()
    end
end
v2.OnClientEvent:Connect(function(p44, p45)
    -- upvalues: (copy) v_u_1, (copy) v_u_43, (copy) v_u_39, (copy) v_u_3
    if p44 == "Convert" then
        if v_u_1.Character and v_u_1.Character:FindFirstChild("Head") then
            v_u_1.Character.Head.CanCollide = false
        end
        if p45 == "Seeker" then
            v_u_43()
            for _, v46 in pairs(game.Players:GetPlayers()) do
                v_u_39(v46)
            end
            local v48 = game.Players.PlayerAdded:Connect(function(p47)
                -- upvalues: (ref) v_u_39
                if p47 ~= game.Players.LocalPlayer then
                    v_u_39(p47)
                end
            end)
            local v49 = v_u_3
            table.insert(v49, v48)
            return
        end
    elseif p44 == "Reset" then
        v_u_43()
    end
end)
v_u_1.CharacterAdded:Connect(function()
    -- upvalues: (copy) v_u_43
    v_u_43()
end)
v_u_1.CharacterRemoving:Connect(function()
    -- upvalues: (copy) v_u_43
    v_u_43()
end)
v_u_1:GetPropertyChangedSignal("Team"):Connect(function()
    -- upvalues: (copy) v_u_1, (copy) v_u_43
    if v_u_1.Team == game.Teams.Human then
        v_u_43()
    end
end)
