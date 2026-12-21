local v_u_1 = game.Players.LocalPlayer
local v_u_2 = script.Parent
local v3 = v_u_2:WaitForChild("MainFrame")
local v4 = v_u_2:WaitForChild("DataReceiver")
local v_u_5 = v3:WaitForChild("ScrollingFrame")
local v_u_6 = v3:WaitForChild("TextLabel")
local v7 = v3:WaitForChild("TextLabel"):WaitForChild("CloseButton")
local v_u_8 = script:WaitForChild("PlayerCard")
local v9 = require(game.ReplicatedStorage.Modules.DraggableObject)
local v_u_10 = require(game.ReplicatedStorage.Modules.Utilities)
local v_u_11 = require(game.ReplicatedStorage.Modules.GameInfo)
v9.new(v3):Enable()
function fetchIcon(p12) -- name: fetchIcon
    return game:GetService("Players"):GetUserThumbnailAsync(p12, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
end
game.Debris:AddItem(v_u_2, 25)
v7.MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_2
    v_u_2:Destroy()
end)
local function v_u_15(p13) -- name: getRankedLayoutOrder
    local v14 = p13.EndTime >= p13.Time and (game.Players:FindFirstChild(p13.UserName) and game.Players[p13.UserName].Team == game.Teams.Human) and true or false
    return (p13.Kills + p13.Infects + (v14 and 100 or 0)) * -1
end
local function v_u_20(p16) -- name: getFinalLayoutOrder
    -- upvalues: (copy) v_u_1, (copy) v_u_11
    local v17 = p16.EndTime >= p16.Time and (game.Players:FindFirstChild(p16.UserName) and game.Players[p16.UserName].Team == game.Teams.Human) and true or false
    local v18 = p16.UserName == v_u_1.Name
    local v19 = v_u_11.InGameFriends[p16.UserId] or v_u_1:IsFriendsWith(p16.UserId)
    return (p16.Kills + p16.Infects + (v17 and 100 or 0) + (v19 and 10000 or 0) + (v18 and 20000 or 0)) * -1
end
v4.Event:Connect(function(p21)
    -- upvalues: (copy) v_u_6, (copy) v_u_1, (copy) v_u_8, (copy) v_u_10, (copy) v_u_5, (copy) v_u_11, (copy) v_u_20, (copy) v_u_15
    local v22 = p21[1]
    local v_u_23 = p21[2]
    v_u_6.Text = v22
    local v24 = v_u_23.Metadata and (v_u_23.Metadata.RoundTime or 300) or 300
    local v_u_25 = {}
    table.sort(v_u_25, function(p26, p27)
        -- upvalues: (copy) v_u_23, (ref) v_u_1
        local v28 = v_u_23[p26.Name]
        local v29 = (v28.EndTime - v28.Time + (v28.UserName == v_u_1.Name and 10000 or false)) * -1
        local v30 = v_u_23[p27.Name]
        return v29 < (v30.EndTime - v30.Time + (v30.UserName == v_u_1.Name and 10000 or false)) * -1
    end)
    for v31, v_u_32 in pairs(v_u_23) do
        if v31 == "Metadata" then
            continue
        end
        local v_u_33 = v_u_8:Clone()
        if not v_u_32.Time then
            v_u_32.Time = os.time()
        end
        if not v_u_32.EndTime then
            v_u_32.EndTime = os.time()
        end
        v_u_33.Survived.Text = v_u_10:secondstominutes(v_u_32.EndTime - v_u_32.Time)
        if v_u_32.StartedInfected then
            v_u_33.Survived.Text = "Infected"
        end
        local v_u_34
        if v_u_32.EndTime >= v_u_32.Time and (game.Players:FindFirstChild(v31) and game.Players[v31].Team == game.Teams.Human) then
            v_u_33.Survived.Text = "Survived"
            v_u_34 = true
        else
            v_u_34 = false
        end
        v_u_33.Kills.Text = v_u_32.Kills
        v_u_33.Infects.Text = v_u_32.Infects
        v_u_33:SetAttribute("UserId", v_u_32.UserId)
        coroutine.wrap(function()
            -- upvalues: (copy) v_u_33, (copy) v_u_32
            local function v35()
                -- upvalues: (ref) v_u_33, (ref) v_u_32
                v_u_33.PlayerInfo.ImageLabel.Image = fetchIcon(v_u_32.UserId)
                v_u_33.PlayerCardProgress.PlayerIcon.Image = v_u_33.PlayerInfo.ImageLabel.Image
            end
            pcall(v35)
        end)()
        table.insert(v_u_25, v_u_33)
        v_u_33.PlayerCardProgress.Visible = true
        v_u_33.PlayerCardProgress.PlayerIcon.Visible = false
        v_u_33.Name = v31
        v_u_33.Parent = v_u_5
        v_u_33.PlayerCardProgress.ProgressBar.Progress.Size = UDim2.new(0, 0, 1, 0)
        local v_u_36 = v_u_34 and 1 or (v_u_32.EndTime - v_u_32.Time) / v24
        task.spawn(function()
            -- upvalues: (copy) v_u_33, (ref) v_u_36, (ref) v_u_34
            task.wait(0.5)
            local v37 = game.TweenService:Create(v_u_33.PlayerCardProgress.ProgressBar.Progress, TweenInfo.new(v_u_36 / 0.7, Enum.EasingStyle.Linear), {
                ["Size"] = UDim2.new(v_u_36, 0, 1, 0)
            })
            v37:Play()
            v37.Completed:Connect(function()
                -- upvalues: (ref) v_u_33, (ref) v_u_34
                v_u_33.PlayerCardProgress.PlayerIcon.Visible = true
                local v38 = v_u_33.PlayerCardProgress.ProgressBar.Progress.StatusForeground
                if v_u_34 then
                    v38.StatusIcon.Visible = false
                    v38.StatusLabel.Visible = true
                    v38.StatusLabel.Text = "W"
                elseif not v_u_34 then
                    v38.StatusIcon.Visible = true
                    v38.StatusLabel.Visible = false
                    v38.StatusLabel.Text = "\240\159\146\128"
                end
            end)
        end)
    end
    local v39 = 0.05
    local v40 = 1
    for _, v41 in pairs(v_u_25) do
        v41.Position = UDim2.new(-v41.Size.X.Scale, 0, v39 + 0.02, 0)
        game.TweenService:Create(v41, TweenInfo.new(0.3), {
            ["Position"] = UDim2.new(0, 0, v39 + 0.02, 0)
        }):Play()
        v39 = v39 + (v41.Size.Y.Scale + 0.02)
        local v42 = v41:GetAttribute("UserId") or 0
        local v43 = v_u_11.InGameFriends[v42] or v_u_1:IsFriendsWith(v42)
        v_u_11.InGameFriends[v42] = v43
        if not v43 then
            continue
        end
        v40 = v40 + 1
    end
    table.sort(v_u_25, function(p44, p45)
        -- upvalues: (ref) v_u_20, (copy) v_u_23
        return v_u_20(v_u_23[p44.Name]) < v_u_20(v_u_23[p45.Name])
    end)
    task.wait(3.5)
    for v46, v47 in pairs(v_u_25) do
        local v48 = v_u_23[v47.Name]
        v47.Survived.Text = v_u_10:secondstominutes((v48.EndTime or os.time()) - (v48.Time or os.time()))
        if v48.StartedInfected then
            v47.Survived.Text = "Infected"
        end
        if v48.EndTime >= v48.Time and (game.Players:FindFirstChild(v46) and game.Players[v46].Team == game.Teams.Human) then
            v47.Survived.Text = "Survived"
        end
        v47.Kills.Text = v48.Kills
        v47.Infects.Text = v48.Infects
        if not v47:FindFirstChild("PlayerInfo") then
            continue
        end
        if game.Players:FindFirstChild(v48.UserName) then
            v47.PlayerInfo.PlayerName.TextColor3 = game.Players[v48.UserName].TeamColor.Color
            v47.Infects.TextColor3 = game.Players[v48.UserName].TeamColor.Color
            v47.Kills.TextColor3 = game.Players[v48.UserName].TeamColor.Color
            v47.Survived.TextColor3 = game.Players[v48.UserName].TeamColor.Color
        else
            v47.PlayerInfo.PlayerName.TextColor3 = game.Teams.Smiling.TeamColor.Color
            v47.Infects.TextColor3 = game.Teams.Smiling.TeamColor.Color
            v47.Kills.TextColor3 = game.Teams.Smiling.TeamColor.Color
            v47.Survived.TextColor3 = game.Teams.Smiling.TeamColor.Color
        end
        if v47.PlayerInfo.PlayerName.TextColor3 == game.Teams.Smiling.TeamColor.Color then
            v47.PlayerInfo.ImageLabel.ImageTransparency = 1
            v47.PlayerInfo.ImageLabel.SmileLabel.Visible = true
        end
        v47.PlayerInfo.PlayerName.Text = v48.DisplayName
        if not v48.UserName or v_u_1.Name ~= v48.UserName then
            continue
        end
        v47.PlayerInfo.PlayerName.Font = Enum.Font.SourceSansItalic
    end
    local v49 = 0
    local v50 = 0.05
    for _, v51 in v_u_25 do
        v49 = v49 + 1
        local v52 = v51:GetAttribute("ExpandedSize") or UDim2.new(1, -25, 0.1, 0)
        game.TweenService:Create(v51, TweenInfo.new(0.5), {
            ["Size"] = v52,
            ["Position"] = UDim2.new(0, 0, v50 + 0.02, 0)
        }):Play()
        v51.PlayerCardProgress.PlayerIcon.Visible = false
        game.TweenService:Create(v51.PlayerCardProgress, TweenInfo.new(0.5), {
            ["Size"] = UDim2.new(0.9, 0, 0.05, 0),
            ["Position"] = UDim2.new(0.1, 0, 1, -2),
            ["AnchorPoint"] = Vector2.new(0, 1)
        }):Play()
        if v40 == v49 then
            v50 = v50 + 0.05
        end
        v50 = v50 + (v52.Y.Scale + 0.02)
    end
    table.sort(v_u_25, function(p53, p54)
        -- upvalues: (ref) v_u_15, (copy) v_u_23
        return v_u_15(v_u_23[p53.Name]) < v_u_15(v_u_23[p54.Name])
    end)
    if #v_u_25 >= 3 then
        if v_u_25[1]:FindFirstChild("PlayerInfo") then
            script.GoldGradient:Clone().Parent = v_u_25[1].PlayerInfo.PlayerName
        end
        if v_u_25[2]:FindFirstChild("PlayerInfo") then
            script.SilverGradient:Clone().Parent = v_u_25[2].PlayerInfo.PlayerName
        end
        if v_u_25[3]:FindFirstChild("PlayerInfo") then
            script.BronzeGradient:Clone().Parent = v_u_25[3].PlayerInfo.PlayerName
        end
        for v_u_55 = 1, 3 do
            if not (v_u_25[v_u_55] and v_u_25[v_u_55]:FindFirstChild("PlayerInfo")) then
                continue
            end
            v_u_25[v_u_55].PlayerInfo.PlayerName.TextColor3 = Color3.new(1, 1, 1)
            v_u_25[v_u_55].Kills.TextColor3 = Color3.new(1, 1, 1)
            v_u_25[v_u_55].Infects.TextColor3 = Color3.new(1, 1, 1)
            v_u_25[v_u_55].Survived.TextColor3 = Color3.new(1, 1, 1)
            v_u_25[v_u_55]:SetAttribute("ExpandedSize", UDim2.new(1, -25, 0.15, 0))
            v_u_25[v_u_55].PlayerInfo.PlayerName.Text = (v_u_55 == 1 and "1ST" or (v_u_55 == 2 and "\194\178\225\180\186\225\180\176" or (v_u_55 == 3 and "\194\179\225\180\191\225\180\176" or false))) .. " " .. v_u_25[v_u_55].PlayerInfo.PlayerName.Text
            pcall(function()
                -- upvalues: (copy) v_u_25, (copy) v_u_55
                local v56 = v_u_25[v_u_55].PlayerInfo
                local v57 = v56.ImageLabel
                v56.ClipsDescendants = true
                v57.Size = UDim2.new(0.5, 0, 3, 0)
                v57.BackgroundTransparency = 1
                v57.ScaleType = Enum.ScaleType.Crop
            end)
        end
    end
end)
