local v_u_1 = game.Players.LocalPlayer
local v_u_2 = script.Parent
local v3 = v_u_2:WaitForChild("MainFrame")
local v4 = v_u_2:WaitForChild("DataReceiver")
local v_u_5 = v3:WaitForChild("ScrollingFrame")
local v_u_6 = v3:WaitForChild("TextLabel")
local v_u_7 = v3:WaitForChild("RewardLabel")
local v8 = v3:WaitForChild("CloseButton")
local v_u_9 = script:WaitForChild("PlayerCard")
local v10 = require(game.ReplicatedStorage.Modules.DraggableObject)
local v_u_11 = require(game.ReplicatedStorage.Modules.Utilities)
local v_u_12 = require(game.ReplicatedStorage.Modules.GameInfo)
v10.new(v3):Enable()
function fetchIcon(p13) -- name: fetchIcon
    return game:GetService("Players"):GetUserThumbnailAsync(p13, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
end
game.Debris:AddItem(v_u_2, 25)
v8.MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_2
    v_u_2:Destroy()
end)
local function v_u_23(p14) -- name: displayWinDataAndGetPlayerData
    -- upvalues: (copy) v_u_6, (copy) v_u_1, (copy) v_u_7
    local v15 = p14[1]
    local v16 = p14[2]
    v_u_6.Text = v15
    local v17 = (v16.Metadata.Rewards == nil or v16.Metadata.Rewards[v_u_1.Name] == nil) and 0 or (v16.Metadata.Rewards[v_u_1.Name] or 0)
    local v18 = math.min(v17, 20)
    for v19 = 1, v18 do
        local v20 = v_u_7
        local v21 = v17 / v18 * v19
        local v22 = math.ceil(v21)
        v20.Text = "+" .. tostring(v22)
        script.CoinSound:Play()
        wait(0.05)
    end
    v_u_7.Text = "+" .. tostring(v17)
    return v16
end
local function v_u_26(p24) -- name: getRankedLayoutOrder
    local v25 = p24.EndTime >= p24.Time and (game.Players:FindFirstChild(p24.UserName) and game.Players[p24.UserName].Team == game.Teams.Human) and true or false
    return (p24.Kills + p24.Infects + (v25 and 100 or 0)) * -1
end
local function v_u_31(p27) -- name: getFinalLayoutOrder
    -- upvalues: (copy) v_u_1, (copy) v_u_12
    local v28 = p27.EndTime >= p27.Time and (game.Players:FindFirstChild(p27.UserName) and game.Players[p27.UserName].Team == game.Teams.Human) and true or false
    local v29 = p27.UserName == v_u_1.Name
    local v30 = v_u_12.InGameFriends[p27.UserId] or v_u_1:IsFriendsWith(p27.UserId)
    return (p27.Kills + p27.Infects + (v28 and 100 or 0) + (v30 and 10000 or 0) + (v29 and 20000 or 0)) * -1
end
v4.Event:Connect(function(p32)
    -- upvalues: (copy) v_u_23, (copy) v_u_1, (copy) v_u_9, (copy) v_u_11, (copy) v_u_5, (copy) v_u_12, (copy) v_u_31, (copy) v_u_26
    local v_u_33 = v_u_23(p32)
    local v34 = v_u_33.Metadata.RoundTime or 300
    local v_u_35 = {}
    table.sort(v_u_35, function(p36, p37)
        -- upvalues: (copy) v_u_33, (ref) v_u_1
        local v38 = v_u_33[p36.Name]
        local v39 = (v38.EndTime - v38.Time + (v38.UserName == v_u_1.Name and 10000 or false)) * -1
        local v40 = v_u_33[p37.Name]
        return v39 < (v40.EndTime - v40.Time + (v40.UserName == v_u_1.Name and 10000 or false)) * -1
    end)
    for v41, v_u_42 in pairs(v_u_33) do
        if v41 == "Metadata" then
            continue
        end
        local v_u_43 = v_u_9:Clone()
        if not v_u_42.Time then
            v_u_42.Time = os.time()
        end
        if not v_u_42.EndTime then
            v_u_42.EndTime = os.time()
        end
        v_u_43.Survived.Text = v_u_11:secondstominutes(v_u_42.EndTime - v_u_42.Time)
        if v_u_42.StartedInfected then
            v_u_43.Survived.Text = "Infected"
        end
        local v_u_44
        if v_u_42.EndTime >= v_u_42.Time and (game.Players:FindFirstChild(v41) and game.Players[v41].Team == game.Teams.Human) then
            v_u_43.Survived.Text = "Survived"
            v_u_44 = true
        else
            v_u_44 = false
        end
        v_u_43.Kills.Text = v_u_42.Kills
        v_u_43.Infects.Text = v_u_42.Infects
        v_u_43:SetAttribute("UserId", v_u_42.UserId)
        coroutine.wrap(function()
            -- upvalues: (copy) v_u_43, (copy) v_u_42
            local function v45()
                -- upvalues: (ref) v_u_43, (ref) v_u_42
                v_u_43.PlayerInfo.ImageLabel.Image = fetchIcon(v_u_42.UserId)
                v_u_43.PlayerCardProgress.PlayerIcon.Image = v_u_43.PlayerInfo.ImageLabel.Image
            end
            pcall(v45)
        end)()
        table.insert(v_u_35, v_u_43)
        v_u_43.PlayerCardProgress.Visible = true
        v_u_43.PlayerCardProgress.PlayerIcon.Visible = false
        v_u_43.Name = v41
        v_u_43.Parent = v_u_5
        v_u_43.PlayerCardProgress.ProgressBar.Progress.Size = UDim2.new(0, 0, 1, 0)
        local v_u_46 = v_u_44 and 1 or (v_u_42.EndTime - v_u_42.Time) / v34
        task.spawn(function()
            -- upvalues: (copy) v_u_43, (ref) v_u_46, (ref) v_u_44
            task.wait(0.5)
            local v47 = game.TweenService:Create(v_u_43.PlayerCardProgress.ProgressBar.Progress, TweenInfo.new(v_u_46 / 0.7, Enum.EasingStyle.Linear), {
                ["Size"] = UDim2.new(v_u_46, 0, 1, 0)
            })
            v47:Play()
            v47.Completed:Connect(function()
                -- upvalues: (ref) v_u_43, (ref) v_u_44
                v_u_43.PlayerCardProgress.PlayerIcon.Visible = true
                local v48 = v_u_43.PlayerCardProgress.ProgressBar.Progress.StatusForeground
                if v_u_44 then
                    v48.StatusIcon.Visible = false
                    v48.StatusLabel.Visible = true
                    v48.StatusLabel.Text = "W"
                elseif not v_u_44 then
                    v48.StatusIcon.Visible = true
                    v48.StatusLabel.Visible = false
                    v48.StatusLabel.Text = "\240\159\146\128"
                end
            end)
        end)
    end
    local v49 = 0.05
    local v50 = 1
    for _, v51 in pairs(v_u_35) do
        v51.Position = UDim2.new(-v51.Size.X.Scale, 0, v49 + 0.02, 0)
        game.TweenService:Create(v51, TweenInfo.new(0.3), {
            ["Position"] = UDim2.new(0, 0, v49 + 0.02, 0)
        }):Play()
        v49 = v49 + (v51.Size.Y.Scale + 0.02)
        local v52 = v51:GetAttribute("UserId") or 0
        local v53 = v_u_12.InGameFriends[v52] or v_u_1:IsFriendsWith(v52)
        v_u_12.InGameFriends[v52] = v53
        if not v53 then
            continue
        end
        v50 = v50 + 1
    end
    table.sort(v_u_35, function(p54, p55)
        -- upvalues: (ref) v_u_31, (copy) v_u_33
        return v_u_31(v_u_33[p54.Name]) < v_u_31(v_u_33[p55.Name])
    end)
    task.wait(3.5)
    for v56, v57 in pairs(v_u_35) do
        local v58 = v_u_33[v57.Name]
        v57.Survived.Text = v_u_11:secondstominutes((v58.EndTime or os.time()) - (v58.Time or os.time()))
        if v58.StartedInfected then
            v57.Survived.Text = "Infected"
        end
        if v58.EndTime >= v58.Time and (game.Players:FindFirstChild(v56) and game.Players[v56].Team == game.Teams.Human) then
            v57.Survived.Text = "Survived"
        end
        v57.Kills.Text = v58.Kills
        v57.Infects.Text = v58.Infects
        if not v57:FindFirstChild("PlayerInfo") then
            continue
        end
        if game.Players:FindFirstChild(v58.UserName) then
            v57.PlayerInfo.PlayerName.TextColor3 = game.Players[v58.UserName].TeamColor.Color
            v57.Infects.TextColor3 = game.Players[v58.UserName].TeamColor.Color
            v57.Kills.TextColor3 = game.Players[v58.UserName].TeamColor.Color
            v57.Survived.TextColor3 = game.Players[v58.UserName].TeamColor.Color
        else
            v57.PlayerInfo.PlayerName.TextColor3 = game.Teams.Smiling.TeamColor.Color
            v57.Infects.TextColor3 = game.Teams.Smiling.TeamColor.Color
            v57.Kills.TextColor3 = game.Teams.Smiling.TeamColor.Color
            v57.Survived.TextColor3 = game.Teams.Smiling.TeamColor.Color
        end
        if v57.PlayerInfo.PlayerName.TextColor3 == game.Teams.Smiling.TeamColor.Color then
            v57.PlayerInfo.ImageLabel.ImageTransparency = 1
            v57.PlayerInfo.ImageLabel.SmileLabel.Visible = true
        end
        v57.PlayerInfo.PlayerName.Text = v58.DisplayName
        if not v58.UserName or v_u_1.Name ~= v58.UserName then
            continue
        end
        v57.PlayerInfo.PlayerName.Font = Enum.Font.SourceSansItalic
    end
    local v59 = 0
    local v60 = 0.05
    for _, v61 in v_u_35 do
        v59 = v59 + 1
        local v62 = v61:GetAttribute("ExpandedSize") or UDim2.new(1, -25, 0.1, 0)
        game.TweenService:Create(v61, TweenInfo.new(0.5), {
            ["Size"] = v62,
            ["Position"] = UDim2.new(0, 0, v60 + 0.02, 0)
        }):Play()
        v61.PlayerCardProgress.PlayerIcon.Visible = false
        game.TweenService:Create(v61.PlayerCardProgress, TweenInfo.new(0.5), {
            ["Size"] = UDim2.new(0.9, 0, 0.05, 0),
            ["Position"] = UDim2.new(0.1, 0, 1, -2),
            ["AnchorPoint"] = Vector2.new(0, 1)
        }):Play()
        if v50 == v59 then
            v60 = v60 + 0.05
        end
        v60 = v60 + (v62.Y.Scale + 0.02)
    end
    table.sort(v_u_35, function(p63, p64)
        -- upvalues: (ref) v_u_26, (copy) v_u_33
        return v_u_26(v_u_33[p63.Name]) < v_u_26(v_u_33[p64.Name])
    end)
    if #v_u_35 >= 3 then
        if v_u_35[1]:FindFirstChild("PlayerInfo") then
            script.GoldGradient:Clone().Parent = v_u_35[1].PlayerInfo.PlayerName
        end
        if v_u_35[2]:FindFirstChild("PlayerInfo") then
            script.SilverGradient:Clone().Parent = v_u_35[2].PlayerInfo.PlayerName
        end
        if v_u_35[3]:FindFirstChild("PlayerInfo") then
            script.BronzeGradient:Clone().Parent = v_u_35[3].PlayerInfo.PlayerName
        end
        for v_u_65 = 1, 3 do
            if not (v_u_35[v_u_65] and v_u_35[v_u_65]:FindFirstChild("PlayerInfo")) then
                continue
            end
            v_u_35[v_u_65].PlayerInfo.PlayerName.TextColor3 = Color3.new(1, 1, 1)
            v_u_35[v_u_65].Kills.TextColor3 = Color3.new(1, 1, 1)
            v_u_35[v_u_65].Infects.TextColor3 = Color3.new(1, 1, 1)
            v_u_35[v_u_65].Survived.TextColor3 = Color3.new(1, 1, 1)
            v_u_35[v_u_65]:SetAttribute("ExpandedSize", UDim2.new(1, -25, 0.15, 0))
            v_u_35[v_u_65].PlayerInfo.PlayerName.Text = (v_u_65 == 1 and "1ST" or (v_u_65 == 2 and "\194\178\225\180\186\225\180\176" or (v_u_65 == 3 and "\194\179\225\180\191\225\180\176" or false))) .. " " .. v_u_35[v_u_65].PlayerInfo.PlayerName.Text
            pcall(function()
                -- upvalues: (copy) v_u_35, (copy) v_u_65
                local v66 = v_u_35[v_u_65].PlayerInfo
                local v67 = v66.ImageLabel
                v66.ClipsDescendants = true
                v67.Size = UDim2.new(0.5, 0, 3, 0)
                v67.BackgroundTransparency = 1
                v67.ScaleType = Enum.ScaleType.Crop
            end)
        end
    end
end)
