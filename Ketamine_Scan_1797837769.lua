local v1 = game.Players.LocalPlayer
local _ = require(game.ReplicatedStorage.Modules.GameInfo).GamePassIDs.nameTagID
local v_u_2 = {
    ["BubbleDuration"] = 15,
    ["MaxBubbles"] = 3,
    ["BackgroundColor3"] = nil,
    ["TextColor3"] = nil,
    ["TextSize"] = 16,
    ["Transparency"] = 0.1,
    ["CornerRadius"] = nil,
    ["TailVisible"] = true,
    ["Padding"] = 8,
    ["MaxWidth"] = 300,
    ["VerticalStudsOffset"] = 0,
    ["BubblesSpacing"] = 6,
    ["MinimizeDistance"] = 40,
    ["MaxDistance"] = 100,
    ["UserSpecificSettings"] = nil,
    ["BackgroundColor3"] = game.Teams.Human.TeamColor.Color,
    ["TextColor3"] = Color3.fromRGB(57, 59, 61),
    ["CornerRadius"] = UDim.new(0, 12),
    ["UserSpecificSettings"] = {}
}
repeat
    task.wait()
until v1.PlayerGui:FindFirstChild("HumanLBGui")
local v_u_3 = v1.PlayerGui.HumanLBGui.GlobalHolder
repeat
    task.wait()
until v1.PlayerGui:FindFirstChild("HumanLBGui")
local v_u_4 = v1.PlayerGui.SmileLBGui.GlobalHolder
repeat
    task.wait()
until #v_u_3:GetChildren() > 3
function adjustSpecialSettings(p5) -- name: adjustSpecialSettings
    -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4
    if p5.Name == "sirener55" then
        local v6 = v_u_2.UserSpecificSettings
        local v7 = p5.UserId
        local v8 = {
            ["BackgroundGradient"] = {
                ["Enabled"] = true,
                ["Color"] = nil,
                ["Color"] = ColorSequence.new(Color3.fromRGB(252, 194, 1), Color3.fromRGB(183, 134, 40))
            }
        }
        v6[v7] = v8
    elseif v_u_3:FindFirstChild(p5.Name) or v_u_4:FindFirstChild(p5.Name) then
        local v9 = v_u_2.UserSpecificSettings
        local v10 = p5.UserId
        local v11 = {
            ["BackgroundGradient"] = {
                ["Enabled"] = true,
                ["Color"] = nil,
                ["Color"] = ColorSequence.new(Color3.fromRGB(126, 0, 252), Color3.fromRGB(91, 0, 183))
            }
        }
        v9[v10] = v11
    end
end
pcall(function()
    -- upvalues: (copy) v_u_2
    for _, v12 in pairs(game.Players:GetPlayers()) do
        v_u_2.UserSpecificSettings[v12.UserId] = {
            ["BackgroundColor3"] = v12.TeamColor.Color
        }
        adjustSpecialSettings(v12)
    end
    game:GetService("Chat"):SetBubbleChatSettings(v_u_2)
end)
for _, v_u_13 in pairs(game.Players:GetPlayers()) do
    v_u_13:GetPropertyChangedSignal("Team"):Connect(function()
        -- upvalues: (copy) v_u_2, (copy) v_u_13
        v_u_2.UserSpecificSettings[v_u_13.UserId] = {
            ["BackgroundColor3"] = v_u_13.TeamColor.Color
        }
        adjustSpecialSettings(v_u_13)
        local function v14()
            -- upvalues: (ref) v_u_2
            game:GetService("Chat"):SetBubbleChatSettings(v_u_2)
        end
        pcall(v14)
    end)
end
game.Players.PlayerAdded:Connect(function(p_u_15)
    -- upvalues: (copy) v_u_2
    p_u_15:GetPropertyChangedSignal("Team"):Connect(function()
        -- upvalues: (ref) v_u_2, (copy) p_u_15
        v_u_2.UserSpecificSettings[p_u_15.UserId] = {
            ["BackgroundColor3"] = p_u_15.TeamColor.Color
        }
        adjustSpecialSettings(p_u_15)
        local function v16()
            -- upvalues: (ref) v_u_2
            game:GetService("Chat"):SetBubbleChatSettings(v_u_2)
        end
        pcall(v16)
    end)
end)
game.Players.PlayerRemoving:Connect(function(p17)
    -- upvalues: (copy) v_u_2
    if v_u_2.UserSpecificSettings[p17.UserId] then
        v_u_2.UserSpecificSettings[p17.UserId] = nil
    end
end)
