local v_u_1 = game.Players.LocalPlayer
local v_u_2 = script.Parent
local v_u_3 = v_u_2:WaitForChild("MainFrame")
local v4 = v_u_2:WaitForChild("DataReceiver")
local v_u_5 = v_u_3:WaitForChild("TitleLabel")
local v_u_6 = v_u_3:WaitForChild("SubtitleLabel")
local v_u_7 = v_u_3:WaitForChild("TopRankFrame")
local v8 = v_u_3:WaitForChild("ContextFrame")
local v_u_9 = v8:WaitForChild("PersonalStatsFrame")
local v_u_10 = v8:WaitForChild("RoundStatsFrame")
local v_u_11 = v_u_9:WaitForChild("RewardLabel")
local v_u_12 = v_u_9:WaitForChild("SummaryLabel")
local v13 = v_u_3:WaitForChild("CloseButton")
local v_u_14 = require(game.ReplicatedStorage.Modules.Utilities)
require(game.ReplicatedStorage.Modules.GameInfo)
local v_u_15 = {}
function fetchIcon(p16) -- name: fetchIcon
    -- upvalues: (copy) v_u_15
    if v_u_15[p16] then
        return v_u_15[p16]
    end
    local v17, v18 = game.Players:GetUserThumbnailAsync(p16, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
    if v18 then
        v_u_15[p16] = v17
    end
    return v17
end
game.Debris:AddItem(v_u_2, 60)
v13.MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_2
    v_u_2:Destroy()
end)
local function v_u_58(p19) -- name: displayWinDataAndGetPlayerData
    -- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_1, (copy) v_u_12, (copy) v_u_11
    local v20 = p19[1]
    local v21 = p19[2]
    local v22 = string.split
    local v23, v24 = table.unpack(v22(v20, "\n"))
    print("winMessage:", v20)
    v_u_5.Text = v23
    if v24 then
        v_u_6.Text = v24
    else
        v_u_6.Visible = false
    end
    local v_u_25 = 0
    local v26 = 0
    local v27 = {}
    local v28 = {}
    for v29, v30 in v21 do
        if not game.Players:FindFirstChild(v29) or v29 ~= v_u_1.Name then
            continue
        end
        for v31, v32 in v30.CoinRewards do
            v_u_25 = v_u_25 + v32
            local v33 = #v31 + 1
            v26 = math.max(v26, v33)
            v27[v31] = (v27[v31] or 0) + v32
        end
    end
    for v34, v35 in v27 do
        table.insert(v28, { v34, v35 })
    end
    table.sort(v28, function(p36, p37)
        return p36[2] < p37[2]
    end)
    local v38 = 0
    local v39 = {}
    for _, v40 in v28 do
        local v41 = v40[2]
        local v42 = #tostring(v41)
        v38 = math.max(v38, v42)
    end
    for _, v43 in v28 do
        local v44 = v43[1]
        local v45 = v43[2]
        local v46 = v26 - #v44 - 1 + 10
        local v47 = v38 - #tostring(v45)
        local v48 = v44 .. ":" .. string.rep(" ", v46 + v47) .. tostring(v45)
        table.insert(v39, v48)
    end
    local v49 = v_u_12
    local v50 = string.rep
    local v51 = 4 - #v39
    v49.Text = v50("\n", (math.max(0, v51))) .. table.concat(v39, "\n")
    v_u_11.Text = "+" .. tostring(v_u_25)
    task.spawn(function()
        -- upvalues: (ref) v_u_25, (ref) v_u_11
        local v52 = v_u_25
        local v53 = math.min(v52, 20)
        for v54 = 1, v53 do
            local v55 = v_u_11
            local v56 = v_u_25 / v53 * v54
            local v57 = math.ceil(v56)
            v55.Text = "+" .. tostring(v57)
            script.CoinSound:Play()
            wait(0.05)
        end
    end)
    return v21
end
local function v_u_61(p59) -- name: getRankedLayoutOrder
    local v60 = p59.EndTime >= p59.Time and (game.Players:FindFirstChild(p59.UserName) and game.Players[p59.UserName].Team == game.Teams.Human) and true or false
    return (p59.Kills + p59.Infects + (v60 and 100 or 0)) * -1
end
v_u_3.Visible = false
v4.Event:Connect(function(p62)
    -- upvalues: (copy) v_u_3, (copy) v_u_58, (copy) v_u_61, (copy) v_u_7, (copy) v_u_1, (copy) v_u_9, (copy) v_u_14, (copy) v_u_10
    v_u_3.Visible = true
    local v_u_63 = v_u_58(p62)
    local _ = v_u_63.Metadata
    local _ = v_u_63.Metadata.RoundTime or 300
    local v64 = {}
    for v65, v66 in v_u_63 do
        if v65 == "Metadata" or not v66.UserId then
            continue
        end
        table.insert(v64, v66)
    end
    print("playerData:", v_u_63)
    table.sort(v64, function(p67, p68)
        -- upvalues: (ref) v_u_61, (copy) v_u_63
        warn(p67, "|", p68)
        return v_u_61(v_u_63[p67.UserName]) < v_u_61(v_u_63[p68.UserName])
    end)
    local v69 = { v_u_7.FirstFrame, v_u_7.SecondFrame, v_u_7.ThirdFrame }
    local function v76(p_u_70, p_u_71, p72) -- name: fillTopRankCard
        if p_u_70.UserName == p_u_70.DisplayName then
            p_u_71.UserLabel.Text = p_u_70.UserName
        end
        p_u_71.UserLabel.Text = string.format("%s (@%s)", p_u_70.DisplayName, p_u_70.UserName)
        if p72 > 1 then
            task.spawn(function()
                -- upvalues: (copy) p_u_71, (copy) p_u_70
                p_u_71.PlayerIcon.ImageTransparency = 1
                p_u_71.PlayerIcon.Image = fetchIcon(p_u_70.UserId) or ""
                game.TweenService:Create(p_u_71.PlayerIcon, TweenInfo.new(0.5), {
                    ["ImageTransparency"] = 0
                }):Play()
            end)
        elseif p72 == 1 then
            p_u_71.PlayerIcon.Image = ""
            local v_u_73 = game.ReplicatedStorage.Animations.FirstPlaceRoundResultsPose.AnimationId
            task.spawn(function()
                -- upvalues: (copy) p_u_70, (copy) p_u_71, (copy) v_u_73
                local v74 = require(game.ReplicatedStorage.Modules.ResultsViewport)
                local v75 = v74.new(p_u_70.UserId, p_u_71.PlayerIcon)
                v74:PlayAnimation(v75, v_u_73)
                v74:AnimateSpiral(v75)
            end)
        end
    end
    for v77 = 1, 3 do
        if v64[v77] then
            v76(v64[v77], v69[v77], v77)
        else
            v69[v77]:Destroy()
        end
    end
    local v_u_78 = v_u_63[v_u_1.Name]
    task.spawn(function()
        -- upvalues: (ref) v_u_9, (copy) v_u_78
        v_u_9.PlayerIcon.ImageTransparency = 1
        v_u_9.PlayerIcon.Image = fetchIcon(v_u_78.UserId) or ""
        game.TweenService:Create(v_u_9.PlayerIcon, TweenInfo.new(0.3), {
            ["ImageTransparency"] = 0
        }):Play()
    end)
    local v79 = v_u_9.InfectsNumber
    local v80 = v_u_78.Infects
    v79.Text = tostring(v80)
    local v81 = v_u_9.KillsNumber
    local v82 = v_u_78.Kills
    v81.Text = tostring(v82)
    local v83 = nil
    for v84, v85 in v64 do
        if v85.UserName ~= v_u_78.UserName then
            continue
        end
        v83 = v84
    end
    v_u_9.RankLabel.Text = ("#%*/%*"):format(v83, #v64)
    if v_u_78.EndTime > v_u_78.Time then
        v_u_9.SurvivedNumber.Text = v_u_14:secondstominutes(v_u_78.EndTime - v_u_78.Time)
    elseif v_u_78.StartedInfected then
        v_u_9.SurvivedNumber.Text = ""
    else
        v_u_9.SurvivedNumber.Text = ""
        v_u_9.SurvivedNumber.SurvivedIcon.Visible = true
    end
    if v_u_78.Survived == true then
        task.delay(1, function()
            -- upvalues: (ref) v_u_9
            if v_u_9.Parent then
                local v86 = v_u_9.DidSurvivedLabel
                v86.Size = UDim2.new(v86.Size.X.Scale, 500, v86.Size.Y.Scale, 200)
                local v87 = game.TweenService:Create(v86, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    ["TextTransparency"] = 0,
                    ["Rotation"] = nil,
                    ["Size"] = nil,
                    ["Position"] = nil,
                    ["Rotation"] = math.random(-20, 20),
                    ["Size"] = UDim2.new(v86.Size.X.Scale, 0, v86.Size.Y.Scale, 0),
                    ["Position"] = UDim2.new(0.15, 0, 0.5, 0)
                })
                v87:Play()
                v87.Completed:Once(function()
                    script.VictoryEffect:Play()
                end)
            end
        end)
    end
    v_u_10.HumansLeftNumber.Text = #game.Teams.Human:GetPlayers()
end)
