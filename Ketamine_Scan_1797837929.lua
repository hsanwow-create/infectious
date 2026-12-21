require(game.ReplicatedStorage.Modules.GameInfo)
local v_u_1 = require(game.ReplicatedStorage.Modules.Utilities)
local _ = game.Players.LocalPlayer
local v_u_2 = 0
local v_u_3 = nil
function fetchIcon(p4) -- name: fetchIcon
    return game:GetService("Players"):GetUserThumbnailAsync(p4, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size352x352)
end
local v_u_5 = script.Parent
local v_u_6 = v_u_5.Parent
local v_u_7 = v_u_6:WaitForChild("ActiveSelection")
function addPlayer(p_u_8, p9) -- name: addPlayer
    -- upvalues: (ref) v_u_3, (copy) v_u_1, (copy) v_u_5, (copy) v_u_6, (copy) v_u_7, (ref) v_u_2
    local v_u_10 = script:WaitForChild("MapButton"):Clone()
    v_u_10.Name = p_u_8
    if v_u_3[p_u_8] ~= nil then
        local v_u_11 = v_u_10.BackgroundColor3
        v_u_10.BackgroundColor3 = Color3.new(1, 0, 0)
        v_u_10:SetAttribute("CooldownTag", v_u_3[p_u_8])
        v_u_10.CooldownLabel.Text = v_u_1:secondstominutes(v_u_3[p_u_8] - os.time())
        task.spawn(function()
            -- upvalues: (copy) v_u_10, (ref) v_u_3, (copy) p_u_8, (ref) v_u_1, (copy) v_u_11
            while wait(1) and (v_u_10.Parent and v_u_3[p_u_8] > os.time()) do
                v_u_10.CooldownLabel.Text = v_u_1:secondstominutes(v_u_3[p_u_8] - os.time())
            end
            if v_u_3[p_u_8] <= os.time() then
                v_u_10.BackgroundColor3 = v_u_11
                v_u_10.CooldownLabel.Text = ""
                v_u_10:SetAttribute("CooldownTag", nil)
            end
        end)
    end
    v_u_10.ImageLabel.Image = p9 or v_u_10.ImageLabel.Image
    v_u_10.TextLabel.Text = p_u_8
    v_u_10.Parent = v_u_5
    v_u_10.MouseButton1Down:Connect(function()
        -- upvalues: (copy) v_u_10
        v_u_10.SelectShadow.BackgroundTransparency = 0.5
    end)
    v_u_10.MouseButton1Up:Connect(function()
        -- upvalues: (copy) v_u_10
        v_u_10.SelectShadow.BackgroundTransparency = 1
    end)
    v_u_10.MouseEnter:Connect(function()
        -- upvalues: (copy) v_u_10
        v_u_10.SelectShadow.BackgroundTransparency = 0.8
    end)
    v_u_10.MouseLeave:Connect(function()
        -- upvalues: (copy) v_u_10
        v_u_10.SelectShadow.BackgroundTransparency = 1
    end)
    v_u_10.MouseButton1Click:Connect(function()
        -- upvalues: (copy) v_u_10, (ref) v_u_6, (ref) v_u_7, (copy) p_u_8, (ref) v_u_2, (ref) v_u_1
        if v_u_10:GetAttribute("CooldownTag") then
            script.Error:Play()
            v_u_6.RequestResponse.Text = "Map On Cooldown"
            return
        elseif v_u_7:FindFirstChild(p_u_8) then
            v_u_7[p_u_8]:Destroy()
        elseif #v_u_7:GetChildren() < v_u_2 then
            v_u_1:makeStat("Folder", {
                ["Name"] = p_u_8,
                ["Parent"] = v_u_7
            })
        end
    end)
end
script.UpdateList.Event:Connect(function(p12, p13, p14)
    -- upvalues: (ref) v_u_3, (ref) v_u_2
    v_u_3 = p14
    v_u_2 = p13
    for _, v15 in pairs(p12) do
        addPlayer(v15[1], v15[2])
    end
end)
