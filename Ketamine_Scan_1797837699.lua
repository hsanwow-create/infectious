local v1 = game:GetService("CollectionService")
local v2 = game:GetService("RunService")
local v_u_3 = game:GetService("TweenService")
local v4 = game:GetService("ContentProvider")
local v_u_5 = game.ReplicatedStorage.RemoteEvent.InteractEvent
local v_u_6 = game.ReplicatedStorage.Bindable:FindFirstChild("Interact") or Instance.new("BindableEvent")
if v_u_6.Parent == nil then
    v_u_6.Parent = game.ReplicatedStorage.Bindable
end
local v_u_7 = game:GetService("UserInputService")
local v_u_8 = game.Players.LocalPlayer
local v9 = script.Parent
local v_u_10 = Instance.new("ScreenGui")
v_u_10.Name = "InteractGui"
v_u_10.DisplayOrder = -1
v_u_10.Parent = v_u_8:WaitForChild("PlayerGui")
local v_u_11 = script:WaitForChild("InteractButton")
local v_u_12 = {}
local v_u_13 = {}
local v_u_28 = v2.Heartbeat:Connect(function(_)
    -- upvalues: (copy) v_u_12, (copy) v_u_8, (copy) v_u_3, (copy) v_u_13
    local v14 = 0
    local v15 = {}
    local v16 = {}
    for _, v17 in v_u_12 do
        local v18, v19, v20, v21, v22
        if v17 then
            v18 = v17.Attachment
            v19 = v17.obj
            local _ = v17.active
            v20 = v17.bttnInstance
            v21 = v17.activationDistance
            v22 = v17.originSize
        else
            v18 = nil
            v19 = nil
            v21 = nil
            v20 = nil
            v22 = nil
        end
        if not (v18 and v19) then
            continue
        end
        local v23 = v18.Position
        if v18:IsA("Attachment") then
            v23 = v18.WorldPosition
        end
        local v24 = nil
        if v_u_8:DistanceFromCharacter(v23) <= v21 and not v17.debounce and (v17.Team and v17.Team == v_u_8.Team.Name or v17.Team == nil) then
            local v25
            v24, v25 = workspace.CurrentCamera:WorldToScreenPoint(v23)
            if v25 then
                if not v17.active then
                    v20.Size = UDim2.new(0, 0, 0, 0)
                    v_u_3:Create(v20, TweenInfo.new(0.2), {
                        ["Size"] = v22
                    }):Play()
                end
                v17.active = true
            end
        else
            if v17.active then
                v_u_3:Create(v20, TweenInfo.new(0.2), {
                    ["Size"] = UDim2.fromScale(0, 0)
                }):Play()
                wait(0.2)
            end
            v17.active = false
            v14 = v14 + 1
        end
        if table.find(v17.Blacklist, v_u_8.Name) then
            v17.active = false
        end
        if #v17.Whitelist > 0 and not table.find(v17.Whitelist, v_u_8.Name) then
            v17.active = false
        end
        local v26 = v17.EnabledSetting
        if typeof(v26) == "Instance" and (v17.EnabledSetting:IsA("BoolValue") and v17.EnabledSetting.Value == false) then
            v17.active = false
        end
        if v17.active then
            if v15[v17.Keybind] == nil then
                v15[v17.Keybind] = (1 / 0)
            end
            if v_u_8:DistanceFromCharacter(v23) <= v15[v17.Keybind] then
                v15[v17.Keybind] = v_u_8:DistanceFromCharacter(v23)
                v16[v17.Keybind] = v17
            end
            v20.Visible = true
            if v17.ScreenPosition then
                v20.Position = UDim2.new(v17.ScreenPosition.X.Scale + v17["2DOffset"].X.Scale, v17.ScreenPosition.X.Offset + v17["2DOffset"].X.Offset, v17.ScreenPosition.Y.Scale + v17["2DOffset"].Y.Scale, v17.ScreenPosition.Y.Offset + v17["2DOffset"].Y.Offset)
            else
                v20.Position = UDim2.new(0 + v17["2DOffset"].X.Scale, v24.x + v17["2DOffset"].X.Offset, 0 + v17["2DOffset"].Y.Scale, v24.y + v17["2DOffset"].Y.Offset)
            end
        else
            if v17.active then
                continue
            end
            v20.Visible = false
        end
    end
    if v16 then
        for _, v27 in pairs(v16) do
            v16[v27.Keybind].closest = true
            if v_u_13[v27.Keybind] and v_u_13[v27.Keybind] ~= v16[v27.Keybind] then
                v_u_13[v27.Keybind].closest = false
            end
            v_u_13[v27.Keybind] = v16[v27.Keybind]
        end
    end
end)
function stringtoudim(p29) -- name: stringtoudim
    local v30 = UDim2.new
    local v31 = p29:gsub(" ", "")
    return v30(table.unpack(v31:split(",")))
end
function getButton() -- name: getButton
    -- upvalues: (copy) v_u_11
    v_u_11:WaitForChild("CenterCircle")
    v_u_11:WaitForChild("Fill")
    v_u_11:WaitForChild("Progress")
    return v_u_11:Clone()
end
function initTag(p_u_32) -- name: initTag
    -- upvalues: (copy) v_u_10, (copy) v_u_8, (copy) v_u_7, (copy) v_u_3, (copy) v_u_5, (copy) v_u_6, (copy) v_u_12
    local v_u_33 = nil
    local function v_u_35() -- name: adjustAtt
        -- upvalues: (copy) p_u_32, (ref) v_u_33
        if p_u_32:IsA("Model") and p_u_32.PrimaryPart then
            v_u_33 = p_u_32.PrimaryPart
        elseif p_u_32:IsA("BasePart") then
            v_u_33 = p_u_32
        elseif p_u_32:IsA("Configuration") then
            local v34 = not (p_u_32:FindFirstChild("Adornee") and p_u_32.Adornee.Value) and (not (p_u_32.Parent:IsA("Part") and p_u_32.Parent) and p_u_32.Parent:IsA("Model"))
            if v34 then
                if p_u_32.Parent.PrimaryPart == nil then
                    v34 = false
                else
                    v34 = p_u_32.Parent.PrimaryPart
                end
            end
            v_u_33 = v34
        end
        if p_u_32:FindFirstChild("InteractAttachment") and p_u_32.InteractAttachment:IsA("Attachment") then
            v_u_33 = p_u_32.InteractAttachment
        elseif p_u_32:FindFirstChild("InteractAttachment", true) and p_u_32:FindFirstChild("InteractAttachment", true):IsA("Attachment") then
            v_u_33 = p_u_32:FindFirstChild("InteractAttachment", true)
        end
        return v_u_33
    end
    if p_u_32 then
        if not p_u_32:WaitForChild("Interactable", 30) then
            return
        end
        local v_u_36 = p_u_32:FindFirstChild("Keybind") and (p_u_32.Keybind.Value or "") or ""
        local _ = p_u_32:FindFirstChild("Image") and p_u_32.Image.Value
        local v_u_37 = getButton()
        v_u_37:WaitForChild("Hint").Text = p_u_32:FindFirstChild("Hint") and (p_u_32.Hint.Value or "Interact") or "Interact"
        v_u_37:WaitForChild("Keybind").Text = v_u_36
        v_u_37.Parent = v_u_10
        v_u_35()
        local v_u_38 = {
            ["Attachment"] = v_u_33
        }
        local v39
        if p_u_32:FindFirstChild("Team") then
            v39 = p_u_32.Team.Value or nil
        else
            v39 = nil
        end
        v_u_38.Team = v39
        v_u_38.NameTag = p_u_32:FindFirstChild("NameTag") and (p_u_32.NameTag.Value or "Standard") or "Standard"
        v_u_38.obj = p_u_32
        v_u_38.Hint = v_u_37.Hint.Text
        v_u_38["2DOffset"] = p_u_32:FindFirstChild("2DOffset") and stringtoudim(p_u_32["2DOffset"].Value) or UDim2.new(0, 0, 0, 0)
        local v40
        if p_u_32:FindFirstChild("ScreenPosition") then
            v40 = stringtoudim(p_u_32.ScreenPosition.Value) or nil
        else
            v40 = nil
        end
        v_u_38.ScreenPosition = v40
        v_u_38.bttnInstance = v_u_37
        v_u_38.EnabledSetting = p_u_32:FindFirstChild("Enabled") or p_u_32:FindFirstChild("Enabled") == nil
        v_u_38.PrimaryColor = p_u_32:FindFirstChild("PrimaryColor") and p_u_32.PrimaryColor.Value or Color3.fromRGB(144, 241, 255)
        v_u_38.active = false
        v_u_38.closest = false
        v_u_38.activationDistance = p_u_32:FindFirstChild("Distance") and (p_u_32.Distance.Value or 5) or 5
        v_u_38.activationDuration = p_u_32:FindFirstChild("ActivationDuration") and (p_u_32.ActivationDuration.Value or 0) or 0
        v_u_38.cooldown = p_u_32:FindFirstChild("Cooldown") and (p_u_32.Cooldown.Value or 1) or 1
        v_u_38.debounce = false
        v_u_38.originSize = p_u_32:FindFirstChild("OriginSize") and stringtoudim(p_u_32.OriginSize.Value) or UDim2.new(1, 0, 0.1, 0)
        v_u_38.hoverSize = UDim2.fromScale(1, 0.08)
        v_u_38.Keybind = v_u_36
        v_u_38.Blacklist = p_u_32:GetAttribute("InteractBlacklist") == nil and {} or (string.split(p_u_32:GetAttribute("InteractBlacklist")) or {})
        v_u_38.Whitelist = p_u_32:GetAttribute("InteractWhitelist") == nil and {} or (string.split(p_u_32:GetAttribute("InteractWhitelist")) or {})
        v_u_38.Connections = {}
        local v41 = v_u_38.EnabledSetting
        if typeof(v41) == "Instance" and v_u_38.EnabledSetting:IsA("BoolValue") then
            if v_u_38.EnabledSetting.Value == false then
                v_u_37.Visible = false
            end
            v_u_38.EnabledSetting.Changed:Connect(function()
                -- upvalues: (copy) v_u_37, (copy) v_u_38
                v_u_37.Visible = v_u_38.EnabledSetting.Value
            end)
        end
        local v_u_42 = v_u_38.originSize
        local v_u_43 = v_u_8.Stats:WaitForChild("LastInput")
        if v_u_43.Value == "Computer" then
            v_u_37.Keybind.Text = v_u_36
            v_u_37.TouchIcon.ImageTransparency = v_u_36 == "" and 0 or 1
            v_u_38.hoverSize = UDim2.fromScale(1, 0.08)
        else
            v_u_37.Keybind.Text = ""
            v_u_37.TouchIcon.ImageTransparency = 0
            v_u_38.hoverSize = UDim2.fromScale(1, 0.2)
        end
        v_u_38.Connections.LLconn = v_u_43.Changed:Connect(function()
            -- upvalues: (copy) v_u_37, (copy) v_u_38, (copy) v_u_43, (copy) v_u_36
            if v_u_37 == nil or v_u_37 and not v_u_37:FindFirstChild("Keybind") then
                v_u_38.Connections.LLconn:Disconnect()
                v_u_38.Connections.LLconn = nil
                return
            elseif v_u_43.Value == "Computer" then
                v_u_37.Keybind.Text = v_u_36
                v_u_37.TouchIcon.ImageTransparency = v_u_36 == "" and 0 or 1
                v_u_38.hoverSize = UDim2.fromScale(1, 0.08)
            else
                v_u_37.Keybind.Text = ""
                v_u_37.TouchIcon.ImageTransparency = 0
                v_u_38.hoverSize = UDim2.fromScale(1, 0.2)
            end
        end)
        if p_u_32:FindFirstChild("ActivationDuration") then
            p_u_32.ActivationDuration.Changed:Connect(function(p44)
                -- upvalues: (copy) v_u_38
                v_u_38.activationDuration = p44
            end)
        end
        if p_u_32:FindFirstChild("Team") then
            p_u_32.Team.Changed:Connect(function(p45)
                -- upvalues: (copy) v_u_38
                v_u_38.Team = p45
            end)
        end
        if p_u_32:FindFirstChild("Adornee") then
            p_u_32.Adornee.Changed:Connect(function()
                -- upvalues: (copy) v_u_35, (copy) v_u_38
                local v46 = v_u_35()
                if v46 then
                    v_u_38.Attachment = v46
                end
            end)
        end
        if p_u_32:FindFirstChild("Hint") then
            p_u_32.Hint.Changed:Connect(function()
                -- upvalues: (copy) v_u_37, (copy) p_u_32, (copy) v_u_38
                v_u_37:WaitForChild("Hint").Text = p_u_32:FindFirstChild("Hint") and p_u_32.Hint.Value or "Interact"
                v_u_38.Hint = v_u_37.Hint.Text
            end)
        end
        if p_u_32:FindFirstChild("PrimaryColor") then
            v_u_37:WaitForChild("CenterCircle").ImageColor3 = p_u_32:FindFirstChild("PrimaryColor") and p_u_32.PrimaryColor.Value or Color3.fromRGB(144, 241, 255)
            p_u_32.PrimaryColor.Changed:Connect(function()
                -- upvalues: (copy) v_u_37, (copy) p_u_32, (copy) v_u_38
                v_u_37:WaitForChild("CenterCircle").ImageColor3 = p_u_32:FindFirstChild("PrimaryColor") and p_u_32.PrimaryColor.Value or Color3.fromRGB(144, 241, 255)
                v_u_38.PrimaryColor = p_u_32.PrimaryColor.Value
            end)
        end
        local v_u_47 = nil
        v_u_38.Connections.UIBegan = v_u_7.InputBegan:Connect(function(p48, p49)
            -- upvalues: (copy) v_u_36, (ref) v_u_7, (ref) v_u_47, (copy) v_u_38, (copy) v_u_37, (ref) v_u_3, (ref) v_u_5, (ref) v_u_6
            if not p49 then
                if v_u_36 ~= "" and (p48.KeyCode == Enum.KeyCode[v_u_36] and (v_u_7:GetFocusedTextBox() == nil and (not v_u_47 and (v_u_38.active and (v_u_38.closest and v_u_37:FindFirstChild("Fill")))))) then
                    v_u_3:Create(v_u_37, TweenInfo.new(0.4), {
                        ["Size"] = v_u_38.hoverSize
                    }):Play()
                    if v_u_37 and v_u_37:FindFirstChild("Progress") then
                        v_u_37.Progress.Visible = true
                    end
                    if v_u_37 and (v_u_37:FindFirstChild("Progress") and v_u_37.Progress:FindFirstChild("Percentage")) then
                        v_u_47 = v_u_3:Create(v_u_37.Progress.Percentage, TweenInfo.new(v_u_38.activationDuration, Enum.EasingStyle.Linear), {
                            ["Value"] = 100
                        })
                        v_u_47:Play()
                        v_u_47.Completed:Connect(function(p50)
                            -- upvalues: (ref) v_u_38, (ref) v_u_5, (ref) v_u_6, (ref) v_u_37, (ref) v_u_3, (ref) v_u_47
                            if p50 == Enum.PlaybackState.Completed and (v_u_38.active and not v_u_38.debounce) then
                                v_u_38.debounce = true
                                v_u_38.bttnInstance.Visible = false
                                v_u_38.active = false
                                v_u_5:FireServer(v_u_38)
                                v_u_6:Fire(v_u_38)
                                wait(v_u_38.cooldown)
                                v_u_38.debounce = false
                            end
                            if v_u_37:FindFirstChild("Fill") and (v_u_37:FindFirstChild("Progress") and v_u_37.Progress:FindFirstChild("Percentage")) then
                                local v_u_51 = v_u_3:Create(v_u_37.Progress.Percentage, TweenInfo.new(0.2), {
                                    ["Value"] = 0
                                })
                                v_u_51:Play()
                                v_u_51.Completed:Connect(function(_)
                                    -- upvalues: (copy) v_u_51, (ref) v_u_37
                                    if v_u_51.PlaybackState == Enum.PlaybackState.Completed then
                                        v_u_37.Progress.Visible = false
                                    end
                                end)
                            end
                            if v_u_47 then
                                v_u_47:Cancel()
                                v_u_47 = nil
                            end
                        end)
                    end
                end
            end
        end)
        v_u_38.Connections.UIEnded = v_u_7.InputEnded:Connect(function(p52)
            -- upvalues: (copy) v_u_36, (ref) v_u_3, (copy) v_u_37, (copy) v_u_42, (ref) v_u_47
            if v_u_36 ~= "" and p52.KeyCode == Enum.KeyCode[v_u_36] then
                local v53 = {
                    ["Size"] = v_u_42
                }
                v_u_3:Create(v_u_37, TweenInfo.new(0.4), v53):Play()
                if v_u_47 then
                    v_u_47:Cancel()
                    v_u_47 = nil
                end
            end
        end)
        local v_u_54 = false
        v_u_38.Connections.MouseButton1Down = v_u_37.MouseButton1Down:Connect(function()
            -- upvalues: (ref) v_u_3, (copy) v_u_37, (copy) v_u_38, (ref) v_u_47, (ref) v_u_54, (ref) v_u_5, (ref) v_u_6
            v_u_3:Create(v_u_37, TweenInfo.new(0.4), {
                ["Size"] = v_u_38.hoverSize
            }):Play()
            if not v_u_47 and (v_u_38.active and (v_u_37 and (v_u_37:FindFirstChild("Progress") and (v_u_37:FindFirstChild("Fill") and v_u_37.Progress:FindFirstChild("Percentage"))))) then
                v_u_54 = true
                v_u_37.Progress.Visible = true
                v_u_47 = v_u_3:Create(v_u_37.Progress.Percentage, TweenInfo.new(v_u_38.activationDuration, Enum.EasingStyle.Linear), {
                    ["Value"] = 100
                })
                v_u_47:Play()
                v_u_47.Completed:Connect(function(p55)
                    -- upvalues: (ref) v_u_38, (ref) v_u_5, (ref) v_u_6, (ref) v_u_37, (ref) v_u_3, (ref) v_u_47
                    if p55 == Enum.PlaybackState.Completed and (v_u_38.active and not v_u_38.debounce) then
                        v_u_38.debounce = true
                        v_u_38.bttnInstance.Visible = false
                        v_u_38.active = false
                        v_u_5:FireServer(v_u_38)
                        v_u_6:Fire(v_u_38)
                        print("firing!", v_u_6)
                        wait(v_u_38.cooldown)
                        v_u_38.debounce = false
                    end
                    if v_u_37:FindFirstChild("Fill") and (v_u_37:FindFirstChild("Progress") and v_u_37.Progress:FindFirstChild("Percentage")) then
                        local v_u_56 = v_u_3:Create(v_u_37.Progress.Percentage, TweenInfo.new(0.2), {
                            ["Value"] = 0
                        })
                        v_u_56:Play()
                        v_u_56.Completed:Connect(function(_)
                            -- upvalues: (copy) v_u_56, (ref) v_u_37
                            if v_u_56.PlaybackState == Enum.PlaybackState.Completed then
                                v_u_37.Progress.Visible = false
                            end
                        end)
                    end
                    if v_u_47 then
                        v_u_47:Cancel()
                        v_u_47 = nil
                    end
                end)
            end
        end)
        v_u_38.Connections.MouseButton1Up = v_u_37.MouseButton1Up:Connect(function()
            -- upvalues: (ref) v_u_54, (ref) v_u_3, (copy) v_u_37, (copy) v_u_42, (ref) v_u_47
            if v_u_54 then
                local v57 = {
                    ["Size"] = v_u_42
                }
                v_u_3:Create(v_u_37, TweenInfo.new(0.4), v57):Play()
                if v_u_47 then
                    v_u_47:Cancel()
                    v_u_47 = nil
                end
                v_u_54 = false
            end
        end)
        v_u_38.Connections.MouseLeave = v_u_37.MouseLeave:Connect(function()
            -- upvalues: (ref) v_u_54, (ref) v_u_3, (copy) v_u_37, (copy) v_u_42, (ref) v_u_47
            if v_u_54 then
                local v58 = {
                    ["Size"] = v_u_42
                }
                v_u_3:Create(v_u_37, TweenInfo.new(0.4), v58):Play()
                if v_u_47 then
                    v_u_47:Cancel()
                    v_u_47 = nil
                end
                v_u_54 = false
            end
        end)
        local v59 = v_u_12
        table.insert(v59, v_u_38)
    end
end
v4:PreloadAsync({ script.InteractButton })
for _, v60 in pairs(v1:GetTagged("Interact")) do
    initTag(v60)
end
local v_u_61 = v1:GetInstanceAddedSignal("Interact"):Connect(initTag)
local v_u_65 = v1:GetInstanceRemovedSignal("Interact"):Connect(function(p62)
    -- upvalues: (copy) v_u_12, (copy) v_u_13
    for v63 = 1, #v_u_12 do
        if v_u_12[v63].obj ~= p62 then
            continue
        end
        if v_u_13[v_u_12[v63].Keybind] == v_u_12[v63].closest then
            v_u_13[v_u_12[v63].Keybind] = nil
        end
        if v_u_12[v63].bttnInstance then
            v_u_12[v63].bttnInstance:Destroy()
            v_u_12[v63].bttnInstance = nil
        end
        for _, v64 in pairs(v_u_12[v63].Connections) do
            v64:Disconnect()
        end
        table.remove(v_u_12, v63)
        return
    end
end)
v9.Humanoid.Died:Connect(function()
    -- upvalues: (ref) v_u_28, (ref) v_u_61, (ref) v_u_65, (copy) v_u_12
    if v_u_28 then
        v_u_28:Disconnect()
        v_u_28 = nil
    end
    if v_u_61 then
        v_u_61:Disconnect()
        v_u_61 = nil
    end
    if v_u_65 then
        v_u_65:Disconnect()
        v_u_65 = nil
    end
    for _, v66 in ipairs(v_u_12) do
        if v66.bttnInstance then
            v66.bttnInstance.Visible = false
        end
        for _, v67 in pairs(v66.Connections) do
            v67:Disconnect()
        end
    end
end)
