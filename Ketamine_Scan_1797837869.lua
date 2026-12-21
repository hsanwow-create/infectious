local v_u_1 = script.Parent
local v_u_2 = v_u_1:WaitForChild("MainFrame")
local v3 = v_u_1:WaitForChild("DataReceiver")
local v_u_4 = game.Players.LocalPlayer
local v_u_5 = script:WaitForChild("Frame")
local v_u_6 = require(game.ReplicatedStorage.Modules.Levels)
local v_u_7 = require(game.ReplicatedStorage.Modules.Utilities)
local v_u_8 = 30
local v_u_9 = false
local v_u_10 = {}
local v_u_11 = nil
local v_u_12 = nil
local function v_u_41(p_u_13) -- name: generateFrame
    -- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_10, (ref) v_u_12, (copy) v_u_6, (copy) v_u_7
    local v14 = v_u_5:Clone()
    v14.Parent = v_u_2
    v_u_10[p_u_13.UserId] = v14
    for _, v_u_15 in ipairs(v_u_12) do
        local v_u_16 = script:WaitForChild("TextButton"):Clone()
        v_u_16.Parent = v14
        local v17 = v_u_15.Name
        local v18 = v_u_15.Value
        v_u_16.Text = v17 .. " | " .. tostring(v18)
        v_u_16.Name = v_u_15.Name
        if v_u_15.Name == "Exp" then
            local v19 = v_u_15.Name
            local v20 = v_u_15.Value
            v_u_16.Text = v19 .. ": " .. tostring(v20) .. "/" .. v_u_6:getLevelData(p_u_13.Stats.Level.Value)
        elseif v_u_15.Name == "LastLogin" or v_u_15.Name == "StartedPlaying" then
            local v21 = v_u_15.Name
            local v22 = v_u_7
            local v23 = os.time() - v_u_15.Value
            v_u_16.Text = v21 .. " | " .. tostring(v22:secondsToDate(v23))
        elseif v_u_15.Name == "Playtime" then
            local v24 = v_u_15.Name
            local v25 = v_u_7
            local v26 = v_u_15.Value
            v_u_16.Text = v24 .. " | " .. tostring(v25:secondsToDate(v26))
        end
        v_u_16.MouseButton1Click:Connect(function()
            -- upvalues: (copy) v_u_16
            v_u_16:Destroy()
        end)
        v_u_15.Changed:Connect(function()
            -- upvalues: (copy) v_u_16, (copy) v_u_15, (ref) v_u_6, (copy) p_u_13, (ref) v_u_7
            local v27 = v_u_16
            local v28 = v_u_15.Name
            local v29 = v_u_15.Value
            v27.Text = v28 .. " | " .. tostring(v29)
            if v_u_15.Name == "Exp" then
                local v30 = v_u_16
                local v31 = v_u_15.Name
                local v32 = v_u_15.Value
                v30.Text = v31 .. ": " .. tostring(v32) .. "/" .. v_u_6:getLevelData(p_u_13.Stats.Level.Value)
                return
            elseif v_u_15.Name == "LastLogin" or v_u_15.Name == "StartedPlaying" then
                local v33 = v_u_16
                local v34 = v_u_15.Name
                local v35 = v_u_7
                local v36 = os.time() - v_u_15.Value
                v33.Text = v34 .. " | " .. tostring(v35:secondsToDate(v36))
            elseif v_u_15.Name == "Playtime" then
                local v37 = v_u_16
                local v38 = v_u_15.Name
                local v39 = v_u_7
                local v40 = v_u_15.Value
                v37.Text = v38 .. " | " .. tostring(v39:secondsToDate(v40))
            end
        end)
    end
end
v3.Event:Connect(function(p42)
    -- upvalues: (copy) v_u_4, (copy) v_u_1, (ref) v_u_11, (ref) v_u_12, (copy) v_u_41
    for _, v43 in pairs(v_u_4.PlayerGui:GetChildren()) do
        if v43.Name ~= v_u_1.Name or v43 == v_u_1 then
            continue
        end
        v43:Destroy()
    end
    local v44 = string.match(p42, "%(([%w%p%s]+)%)")
    v_u_11 = v44:gsub(" ", ""):split(",")
    print(v44, v_u_11)
    for _, v45 in ipairs(game.Players:GetPlayers()) do
        v_u_12 = {}
        if v44 == "all" then
            for _, v46 in ipairs(v45.Stats:GetChildren()) do
                if not v46:IsA("ValueBase") then
                    continue
                end
                local v47 = v_u_12
                table.insert(v47, v46)
            end
            for _, v48 in ipairs(v45.Settings:GetChildren()) do
                if not v48:IsA("ValueBase") then
                    continue
                end
                local v49 = v_u_12
                table.insert(v49, v48)
            end
        else
            if #v_u_11 <= 0 then
                return
            end
            for _, v50 in pairs(v_u_11) do
                if not (v45.Stats:FindFirstChild(v50) and v45.Stats[v50]:IsA("ValueBase")) then
                    continue
                end
                local v51 = v_u_12
                local v52 = v45.Stats[v50]
                table.insert(v51, v52)
            end
            for _, v53 in pairs(v_u_11) do
                if not (v45.Settings:FindFirstChild(v53) and v45.Stats[v53]:IsA("ValueBase")) then
                    continue
                end
                local v54 = v_u_12
                local v55 = v45.Settings[v53]
                table.insert(v54, v55)
            end
        end
        if v45 == v_u_4 then
            continue
        end
        v_u_41(v45)
    end
end)
game.Players.PlayerRemoving:Connect(function(p56)
    -- upvalues: (copy) v_u_10
    if v_u_10[p56.UserId] then
        v_u_10[p56.UserId]:Destroy()
        v_u_10[p56.UserId] = nil
    end
end)
game.Players.PlayerAdded:Connect(function(p57)
    -- upvalues: (copy) v_u_41
    v_u_41(p57)
end)
v_u_2.Range.MouseButton1Click:Connect(function()
    -- upvalues: (ref) v_u_8, (copy) v_u_2
    v_u_8 = v_u_8 + 5
    if v_u_8 > 150 then
        v_u_8 = 30
    end
    local v58 = v_u_8
    v_u_2.Range.Text = "Range: " .. tostring(v58)
end)
v_u_2.ResetOnSpawn.MouseButton1Click:Connect(function()
    -- upvalues: (ref) v_u_9, (copy) v_u_1, (copy) v_u_2
    v_u_9 = not v_u_9
    v_u_1.ResetOnSpawn = v_u_9
    local v59 = v_u_9
    v_u_2.ResetOnSpawn.Text = "ResetOnSpawn: " .. tostring(v59)
end)
local v_u_74 = game["Run Service"].Heartbeat:Connect(function()
    -- upvalues: (copy) v_u_10, (copy) v_u_7, (ref) v_u_8
    for _, v60 in pairs(game.Players:GetPlayers()) do
        local v61 = v_u_10[v60.UserId]
        if not (v61 and v_u_7:playerHasHRP(v60)) then
            continue
        end
        local v62, v63 = workspace.CurrentCamera:WorldToScreenPoint(v60.Character.Humanoid.Torso and (v60.Character.Humanoid.Torso.Position or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0))
        if v62.z >= v_u_8 then
            v63 = false
        end
        v61.Visible = v63
        local v64 = Vector2.new(v62.X, v62.Y)
        v61.Position = UDim2.new(0, v64.X, 0, v64.Y)
        if v61:FindFirstChild("LastLogin") then
            local v65 = v61:FindFirstChild("LastLogin")
            local v66 = v_u_7
            local v67 = os.time() - v60.Stats.LastLogin.Value
            v65.Text = "LastLogin | " .. tostring(v66:secondsToDate(v67))
        end
        if v61:FindFirstChild("StartedPlaying") then
            local v68 = v61:FindFirstChild("StartedPlaying")
            local v69 = v_u_7
            local v70 = os.time() - v60.Stats.StartedPlaying.Value
            v68.Text = "StartedPlaying | " .. tostring(v69:secondsToDate(v70))
        end
        if not v61:FindFirstChild("Playtime") then
            continue
        end
        local v71 = v61:FindFirstChild("Playtime")
        local v72 = v_u_7
        local v73 = v60.Stats.Playtime.Value
        v71.Text = "Playtime | " .. tostring(v72:secondsToDate(v73))
    end
end)
v_u_2.Exit.MouseButton1Click:Connect(function()
    -- upvalues: (ref) v_u_74, (copy) v_u_1
    if v_u_74 then
        v_u_74:Disconnect()
        v_u_74 = nil
    end
    v_u_1:Destroy()
end)
