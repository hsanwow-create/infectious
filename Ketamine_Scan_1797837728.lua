local v_u_1 = game.Players.LocalPlayer
local v2 = v_u_1:WaitForChild("Settings")
local v_u_3 = script.Parent:WaitForChild("ScrollingFrame")
local v_u_4 = game.ReplicatedStorage.RemoteEvent.SettingsEvent
local v_u_5 = v_u_1:WaitForChild("Stats"):WaitForChild("LastInput")
local v_u_6 = require(game.ReplicatedStorage.Modules.TopbarManager)
local v_u_7 = require(game.ReplicatedStorage.Modules.Utilities)
v_u_7:setupAdjustibleScrollingFrame(v_u_3, 24)
local function v11(p_u_8, p_u_9) -- name: setupToggleSettings
    -- upvalues: (copy) v_u_4
    local v_u_10 = p_u_9.Name
    p_u_8.MouseButton1Click:Connect(function()
        -- upvalues: (copy) p_u_9, (ref) v_u_4, (copy) v_u_10
        if p_u_9.Value == true then
            v_u_4:FireServer(v_u_10, false)
        elseif p_u_9.Value == false then
            v_u_4:FireServer(v_u_10, true)
        end
    end)
    if p_u_9.Value == true then
        p_u_8.Text = "\226\156\147"
    elseif p_u_9.Value == false then
        p_u_8.Text = ""
    end
    p_u_9.Changed:Connect(function()
        -- upvalues: (copy) p_u_9, (copy) p_u_8
        if p_u_9.Value == true then
            p_u_8.Text = "\226\156\147"
        elseif p_u_9.Value == false then
            p_u_8.Text = ""
        end
    end)
end
local function v78(p12, p13, p14, p15) -- name: setupSliderSettings
    -- upvalues: (copy) v_u_5, (copy) v_u_4
    local v_u_16 = p13.Name
    local v_u_17 = p12:WaitForChild("SliderButton")
    v_u_17.MouseButton1Down:Connect(function()
        -- upvalues: (copy) v_u_17
        v_u_17.ImageLabel.ImageColor3 = Color3.fromRGB(128, 128, 128)
    end)
    v_u_17.MouseButton1Up:Connect(function()
        -- upvalues: (copy) v_u_17
        v_u_17.ImageLabel.ImageColor3 = Color3.fromRGB(48, 48, 48)
    end)
    v_u_17.MouseEnter:Connect(function()
        -- upvalues: (copy) v_u_17
        v_u_17.ImageLabel.ImageColor3 = Color3.fromRGB(30, 30, 30)
    end)
    v_u_17.MouseLeave:Connect(function()
        -- upvalues: (copy) v_u_17
        v_u_17.ImageLabel.ImageColor3 = Color3.fromRGB(48, 48, 48)
    end)
    local v_u_18 = p14 or 0
    local v_u_19 = p15 or 100
    local v20 = p13.Value
    v_u_17.Position = UDim2.new((v20 - v_u_18) / (v_u_19 - v_u_18), 0, v_u_17.Position.Y.Scale, 0)
    v_u_17.TextLabel.Text = math.round(v20)
    v_u_17.MouseButton1Down:Connect(function()
        -- upvalues: (ref) v_u_5, (copy) v_u_17, (copy) v_u_18, (copy) v_u_19, (ref) v_u_4, (copy) v_u_16
        if v_u_5.Value ~= "Gamepad" then
            local function v28() -- name: update
                -- upvalues: (ref) v_u_17, (ref) v_u_18, (ref) v_u_19
                local v21 = game.UserInputService:GetMouseLocation()
                local v22 = v_u_17.Parent.BG.AbsoluteSize.X
                local v23 = v_u_17.Parent.BG.AbsolutePosition.X
                local v24 = (v21.X - v23) / 10 + 0.5
                local v25 = math.floor(v24) * 10 / v22
                local v26 = math.clamp(v25, 0, 1)
                v_u_17.Position = UDim2.new(v26, 0, v_u_17.Position.Y.Scale, 0)
                local v27 = v_u_18 + v26 * (v_u_19 - v_u_18)
                v_u_17.TextLabel.Text = math.round(v27)
            end
            local v_u_29 = game:GetService("RunService").RenderStepped:Connect(v28)
            local v_u_30 = nil
            v_u_30 = game:GetService("UserInputService").InputEnded:Connect(function(p31)
                -- upvalues: (copy) v_u_29, (ref) v_u_30, (ref) v_u_4, (ref) v_u_16, (ref) v_u_17
                if p31.UserInputType == Enum.UserInputType.MouseButton1 or p31.UserInputType == Enum.UserInputType.Touch then
                    v_u_29:Disconnect()
                    v_u_30:Disconnect()
                    local v32 = v_u_4
                    local v33 = v_u_16
                    local v34 = v_u_17.TextLabel.Text
                    v32:FireServer(v33, tonumber(v34) or 50)
                end
            end)
        end
    end)
    local v_u_35 = false
    v_u_17.SelectionGained:Connect(function()
        -- upvalues: (ref) v_u_5, (ref) v_u_35, (copy) v_u_17, (copy) v_u_18, (copy) v_u_19, (ref) v_u_4, (copy) v_u_16
        if v_u_5.Value == "Gamepad" and not v_u_35 then
            local v36 = game:GetService("UserInputService")
            local v37 = game:GetService("RunService")
            local v38 = v_u_17.Parent.BG.AbsoluteSize.X
            local v_u_39 = v_u_17.Position.X.Scale
            local v_u_40 = v_u_39
            local v_u_41 = 10 / v38
            local v_u_42 = 0
            local v_u_43 = 0
            local v_u_44 = false
            local v_u_45 = 0
            local v_u_46 = nil
            local v_u_47 = nil
            local v_u_48 = nil
            local v_u_49 = nil
            local v_u_50 = nil
            local v_u_51 = nil
            local function v_u_58(p52) -- name: finish
                -- upvalues: (ref) v_u_46, (ref) v_u_47, (ref) v_u_48, (ref) v_u_49, (ref) v_u_50, (ref) v_u_51, (ref) v_u_35, (ref) v_u_4, (ref) v_u_16, (ref) v_u_17, (copy) v_u_39, (ref) v_u_40, (ref) v_u_18, (ref) v_u_19
                if v_u_46 then
                    v_u_46:Disconnect()
                end
                if v_u_47 then
                    v_u_47:Disconnect()
                end
                if v_u_48 then
                    v_u_48:Disconnect()
                end
                if v_u_49 then
                    v_u_49:Disconnect()
                end
                if v_u_50 then
                    v_u_50:Disconnect()
                end
                if v_u_51 then
                    v_u_51:Disconnect()
                end
                v_u_35 = false
                if p52 then
                    local v53 = v_u_4
                    local v54 = v_u_16
                    local v55 = v_u_17.TextLabel.Text
                    v53:FireServer(v54, tonumber(v55) or 50)
                else
                    local v56 = v_u_39
                    v_u_40 = math.clamp(v56, 0, 1)
                    v_u_17.Position = UDim2.new(v_u_40, 0, v_u_17.Position.Y.Scale, 0)
                    local v57 = v_u_18 + v_u_40 * (v_u_19 - v_u_18)
                    v_u_17.TextLabel.Text = math.round(v57)
                end
            end
            local v59 = v_u_40
            v_u_40 = math.clamp(v59, 0, 1)
            v_u_17.Position = UDim2.new(v_u_40, 0, v_u_17.Position.Y.Scale, 0)
            local v60 = v_u_18 + v_u_40 * (v_u_19 - v_u_18)
            v_u_17.TextLabel.Text = math.round(v60)
            v_u_48 = v36.InputChanged:Connect(function(p61, _)
                -- upvalues: (ref) v_u_45
                if p61.UserInputType == Enum.UserInputType.Gamepad1 and p61.KeyCode == Enum.KeyCode.Thumbstick1 then
                    local v62 = p61.Position.X
                    if math.abs(v62) < 0.15 then
                        v_u_45 = 0
                        return
                    end
                    v_u_45 = v62
                end
            end)
            v_u_47 = v36.InputBegan:Connect(function(p63, _)
                -- upvalues: (ref) v_u_42, (ref) v_u_43, (ref) v_u_44, (ref) v_u_40, (copy) v_u_41, (ref) v_u_17, (ref) v_u_18, (ref) v_u_19, (ref) v_u_35, (copy) v_u_58
                if p63.UserInputType == Enum.UserInputType.Gamepad1 then
                    if p63.KeyCode == Enum.KeyCode.DPadLeft then
                        v_u_42 = -1
                        v_u_43 = 0
                        v_u_44 = false
                        local v64 = v_u_40 + -1 * v_u_41
                        v_u_40 = math.clamp(v64, 0, 1)
                        v_u_17.Position = UDim2.new(v_u_40, 0, v_u_17.Position.Y.Scale, 0)
                        local v65 = v_u_18 + v_u_40 * (v_u_19 - v_u_18)
                        v_u_17.TextLabel.Text = math.round(v65)
                        return
                    elseif p63.KeyCode == Enum.KeyCode.DPadRight then
                        v_u_42 = 1
                        v_u_43 = 0
                        v_u_44 = false
                        local v66 = v_u_40 + 1 * v_u_41
                        v_u_40 = math.clamp(v66, 0, 1)
                        v_u_17.Position = UDim2.new(v_u_40, 0, v_u_17.Position.Y.Scale, 0)
                        local v67 = v_u_18 + v_u_40 * (v_u_19 - v_u_18)
                        v_u_17.TextLabel.Text = math.round(v67)
                    elseif (p63.KeyCode == Enum.KeyCode.DPadDown or p63.KeyCode == Enum.KeyCode.DPadUp) and v_u_35 then
                        v_u_58(true)
                    end
                else
                    return
                end
            end)
            v_u_49 = v36.InputEnded:Connect(function(p68, _)
                -- upvalues: (ref) v_u_42, (ref) v_u_43, (ref) v_u_44, (ref) v_u_46, (ref) v_u_47, (ref) v_u_48, (ref) v_u_49, (ref) v_u_50, (ref) v_u_51, (ref) v_u_35, (copy) v_u_39, (ref) v_u_40, (ref) v_u_17, (ref) v_u_18, (ref) v_u_19
                if p68.UserInputType == Enum.UserInputType.Gamepad1 then
                    if p68.KeyCode == Enum.KeyCode.DPadLeft or p68.KeyCode == Enum.KeyCode.DPadRight then
                        v_u_42 = 0
                        v_u_43 = 0
                        v_u_44 = false
                    elseif p68.KeyCode == Enum.KeyCode.ButtonB then
                        if v_u_46 then
                            v_u_46:Disconnect()
                        end
                        if v_u_47 then
                            v_u_47:Disconnect()
                        end
                        if v_u_48 then
                            v_u_48:Disconnect()
                        end
                        if v_u_49 then
                            v_u_49:Disconnect()
                        end
                        if v_u_50 then
                            v_u_50:Disconnect()
                        end
                        if v_u_51 then
                            v_u_51:Disconnect()
                        end
                        v_u_35 = false
                        local v69 = v_u_39
                        v_u_40 = math.clamp(v69, 0, 1)
                        v_u_17.Position = UDim2.new(v_u_40, 0, v_u_17.Position.Y.Scale, 0)
                        local v70 = v_u_18 + v_u_40 * (v_u_19 - v_u_18)
                        v_u_17.TextLabel.Text = math.round(v70)
                    end
                else
                    return
                end
            end)
            v_u_46 = v37.RenderStepped:Connect(function(p71)
                -- upvalues: (ref) v_u_45, (ref) v_u_40, (ref) v_u_17, (ref) v_u_18, (ref) v_u_19, (ref) v_u_42, (ref) v_u_43, (ref) v_u_44, (copy) v_u_41
                if v_u_45 ~= 0 then
                    local v72 = v_u_40 + v_u_45 * 1 * p71
                    v_u_40 = math.clamp(v72, 0, 1)
                    v_u_17.Position = UDim2.new(v_u_40, 0, v_u_17.Position.Y.Scale, 0)
                    local v73 = v_u_18 + v_u_40 * (v_u_19 - v_u_18)
                    v_u_17.TextLabel.Text = math.round(v73)
                end
                if v_u_42 ~= 0 then
                    v_u_43 = v_u_43 + p71
                    if v_u_44 then
                        if v_u_43 >= 0.08 then
                            local v74 = v_u_40 + v_u_42 * v_u_41
                            v_u_40 = math.clamp(v74, 0, 1)
                            v_u_17.Position = UDim2.new(v_u_40, 0, v_u_17.Position.Y.Scale, 0)
                            local v75 = v_u_18 + v_u_40 * (v_u_19 - v_u_18)
                            v_u_17.TextLabel.Text = math.round(v75)
                            v_u_43 = 0
                        end
                    elseif v_u_43 >= 0.32 then
                        local v76 = v_u_40 + v_u_42 * v_u_41
                        v_u_40 = math.clamp(v76, 0, 1)
                        v_u_17.Position = UDim2.new(v_u_40, 0, v_u_17.Position.Y.Scale, 0)
                        local v77 = v_u_18 + v_u_40 * (v_u_19 - v_u_18)
                        v_u_17.TextLabel.Text = math.round(v77)
                        v_u_43 = 0
                        v_u_44 = true
                        return
                    end
                end
            end)
            v_u_50 = game.GuiService.MenuOpened:Connect(v_u_58)
            v_u_51 = v_u_17.SelectionLost:Connect(function()
                -- upvalues: (copy) v_u_58
                v_u_58(true)
            end)
            v_u_35 = true
        end
    end)
end
local function v82(p_u_79, p_u_80) -- name: setupInverseToggleSettings
    -- upvalues: (copy) v_u_4
    local v_u_81 = p_u_80.Name
    p_u_79.MouseButton1Click:Connect(function()
        -- upvalues: (copy) p_u_80, (ref) v_u_4, (copy) v_u_81
        if p_u_80.Value == true then
            v_u_4:FireServer(v_u_81, false)
        elseif p_u_80.Value == false then
            v_u_4:FireServer(v_u_81, true)
        end
    end)
    if p_u_80.Value == true then
        p_u_79.Text = ""
    elseif p_u_80.Value == false then
        p_u_79.Text = "\226\156\147"
    end
    p_u_80.Changed:Connect(function()
        -- upvalues: (copy) p_u_80, (copy) p_u_79
        if p_u_80.Value == true then
            p_u_79.Text = ""
        elseif p_u_80.Value == false then
            p_u_79.Text = "\226\156\147"
        end
    end)
end
repeat
    task.wait()
until v_u_1:WaitForChild("DataLoaded").Value
local v_u_83 = v2:WaitForChild("BackgroundMusicDisabled")
if v_u_83.Value then
    game.SoundService.BG.Volume = 0
else
    game.SoundService.BG.Volume = 1
end
v_u_83.Changed:Connect(function()
    -- upvalues: (copy) v_u_83
    if v_u_83.Value then
        game.SoundService.BG.Volume = 0
    else
        game.SoundService.BG.Volume = 1
    end
end)
v82(v_u_3.BackgroundMusicFrame.TextButton, v_u_83)
local v_u_84 = v_u_1:WaitForChild("Settings"):WaitForChild("EmoteSounds")
if v_u_84.Value then
    game.SoundService.Emotes.Volume = 0
else
    game.SoundService.Emotes.Volume = 1
end
v_u_84.Changed:Connect(function()
    -- upvalues: (copy) v_u_84
    if v_u_84.Value then
        game.SoundService.Emotes.Volume = 0
    else
        game.SoundService.Emotes.Volume = 1
    end
end)
v82(v_u_3.EmoteSoundsFrame.TextButton, v_u_84)
local v85 = v_u_1:WaitForChild("Settings"):WaitForChild("EmoteSyncing")
v11(v_u_3.EmoteSyncingFrame.TextButton, v85)
local v86 = v_u_1:WaitForChild("Settings"):WaitForChild("EmoteCamera");
(function(p_u_87, p_u_88, p_u_89) -- name: setupPagedOptions
    -- upvalues: (copy) v_u_4
    local v_u_90 = p_u_89.Name
    local v_u_91 = table.find(p_u_88, p_u_89.Value) or 1
    p_u_87.Text = p_u_89.Value
    p_u_89.Changed:Connect(function()
        -- upvalues: (copy) p_u_87, (copy) p_u_89
        p_u_87.Text = p_u_89.Value
    end)
    p_u_87.Activated:Connect(function()
        -- upvalues: (copy) p_u_88, (ref) v_u_91, (ref) v_u_4, (copy) v_u_90
        local v92 = p_u_88[v_u_91 + 1] and v_u_91 + 1 or 1
        local v93 = p_u_88[v_u_91 + 1] == nil and 1 or v92
        v_u_4:FireServer(v_u_90, p_u_88[v93])
        v_u_91 = v93
    end)
end)(v_u_3.EmoteCameraFrame.TextButton, { "Default", "Head", "Torso" }, v86)
local v_u_94 = v_u_1:WaitForChild("Settings"):WaitForChild("Voicelines")
if v_u_94.Value then
    game.SoundService.Voicelines.Volume = 0
else
    game.SoundService.Voicelines.Volume = 1
end
v_u_94.Changed:Connect(function()
    -- upvalues: (copy) v_u_94
    if v_u_94.Value then
        game.SoundService.Voicelines.Volume = 0
    else
        game.SoundService.Voicelines.Volume = 1
    end
end)
v82(v_u_3.VoicelinesFrame.TextButton, v_u_94)
local v_u_95 = v_u_3.FastModeFrame.TextButton
local v_u_96 = nil
v_u_96 = v_u_95.MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_95, (ref) v_u_96
    v_u_95.Visible = false
    if v_u_96 then
        v_u_96:Disconnect()
        v_u_96 = nil
    end
    v_u_95.Parent.Tip.Text = "Working..."
    game.Lighting.GlobalShadows = false
    for _, v97 in ipairs(workspace:GetDescendants()) do
        if v97:IsA("BasePart") then
            v97.Material = "Plastic"
        else
            if not ((v97:IsA("PointLight") or v97:IsA("SpotLight")) and v97.Shadows) then
                continue
            end
            v97.Shadows = false
        end
    end
    if workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("System") then
        workspace.Map.System.ChildAdded:Connect(function(p98)
            repeat
                wait()
            until p98.PrimaryPart
            for _, v99 in ipairs(p98:GetDescendants()) do
                if v99:IsA("BasePart") then
                    v99.Material = "Plastic"
                else
                    if not ((v99:IsA("PointLight") or v99:IsA("SpotLight")) and v99.Shadows) then
                        continue
                    end
                    v99.Shadows = false
                end
            end
        end)
    end
    v_u_95.Parent.Tip.Text = "Rejoin game to undo fast mode!"
    wait(10)
    v_u_95.Visible = false
end)
local v_u_100 = v2:WaitForChild("QuickChatEnabled");
(function() -- name: QCToggler
    -- upvalues: (copy) v_u_100, (copy) v_u_6, (copy) v_u_1
    if v_u_100.Value then
        if v_u_6:get("QuickChat") then
            v_u_6.icons.QuickChat:setEnabled(not game.TextChatService:CanUserChatAsync(v_u_1.UserId))
        end
    elseif v_u_6:get("QuickChat") then
        v_u_6.icons.QuickChat:setEnabled(false)
    end
    v_u_100.Changed:Connect(function()
        -- upvalues: (ref) v_u_100, (ref) v_u_6, (ref) v_u_1
        if v_u_100.Value then
            if v_u_6:get("QuickChat") then
                v_u_6.icons.QuickChat:setEnabled(not game.TextChatService:CanUserChatAsync(v_u_1.UserId))
                return
            end
        elseif v_u_6:get("QuickChat") then
            v_u_6.icons.QuickChat:setEnabled(false)
        end
    end)
end)()
v11(v_u_3.QuickChatFrame.TextButton, v_u_100)
local v_u_101 = v2:WaitForChild("DamageIndicators");
(function() -- name: DEiToggler
    -- upvalues: (copy) v_u_7, (copy) v_u_101
    local function v_u_107(p102, p103) -- name: spawnDI
        -- upvalues: (ref) v_u_7
        local v104 = v_u_7:makeStat("Part", {
            ["Size"] = Vector3.new(0, 0, 0),
            ["Transparency"] = 1,
            ["CanCollide"] = false,
            ["CanQuery"] = false,
            ["Anchored"] = true,
            ["CFrame"] = nil,
            ["Name"] = "DIPart",
            ["Parent"] = nil,
            ["CFrame"] = CFrame.new(p103),
            ["Parent"] = workspace.Particles
        })
        local v105 = v_u_7:makeStat("BillboardGui", {
            ["Size"] = nil,
            ["AlwaysOnTop"] = true,
            ["Parent"] = nil,
            ["Size"] = UDim2.fromScale(2, 1),
            ["Parent"] = v104
        })
        local v106 = v_u_7:makeStat("TextLabel", {
            ["BackgroundTransparency"] = 1,
            ["TextScaled"] = true,
            ["TextColor3"] = nil,
            ["Size"] = nil,
            ["Text"] = nil,
            ["Parent"] = nil,
            ["TextColor3"] = Color3.new(1, 0, 0),
            ["Size"] = UDim2.fromScale(1, 1),
            ["Text"] = tostring(p102),
            ["Parent"] = v105
        })
        game.TweenService:Create(v104, TweenInfo.new(1), {
            ["CFrame"] = v104.CFrame + Vector3.new(0, 1, 0)
        }):Play()
        game.TweenService:Create(v106, TweenInfo.new(1), {
            ["TextTransparency"] = 1
        }):Play()
        game.Debris:AddItem(v104, 1)
    end
    local v_u_108
    if v_u_101.Value then
        v_u_108 = game.ReplicatedStorage.RemoteEvent.DamageIndication.OnClientEvent:Connect(function(p109, p110, p111, p112)
            -- upvalues: (copy) v_u_107
            v_u_107(p109, (Vector3.new(p110, p111, p112)))
        end)
    else
        v_u_108 = nil
    end
    v_u_101.Changed:Connect(function()
        -- upvalues: (ref) v_u_108, (ref) v_u_101, (copy) v_u_107
        if v_u_108 then
            v_u_108:Disconnect()
            v_u_108 = nil
        end
        if v_u_101.Value then
            v_u_108 = game.ReplicatedStorage.RemoteEvent.DamageIndication.OnClientEvent:Connect(function(p113, p114, p115, p116)
                -- upvalues: (ref) v_u_107
                v_u_107(p113, (Vector3.new(p114, p115, p116)))
            end)
        end
    end)
end)()
v11(v_u_3.DamageIndicatorsFrame.TextButton, v_u_101)
local v_u_117 = v_u_1:WaitForChild("Settings"):WaitForChild("InfectParticlesDisabled")
local function v_u_122() -- name: renderInfPart
    -- upvalues: (copy) v_u_117
    if v_u_117.Value == true then
        for _, v118 in pairs(game.CollectionService:GetTagged("SmileEmitter")) do
            if not v118:IsA("ParticleEmitter") then
                continue
            end
            v118.Enabled = false
        end
        for _, v119 in pairs(game.CollectionService:GetTagged("Beam")) do
            if not v119:IsA("Beam") then
                continue
            end
            v119.Enabled = false
        end
    elseif v_u_117.Value == false then
        for _, v120 in pairs(game.CollectionService:GetTagged("SmileEmitter")) do
            if not v120:IsA("ParticleEmitter") then
                continue
            end
            v120.Enabled = true
        end
        for _, v121 in pairs(game.CollectionService:GetTagged("Beam")) do
            if not v121:IsA("Beam") then
                continue
            end
            v121.Enabled = true
        end
    end
end
v_u_122()
v_u_117.Changed:Connect(function()
    -- upvalues: (copy) v_u_122
    v_u_122()
end)
game.CollectionService:GetInstanceAddedSignal("SmileEmitter"):Connect(function(p123)
    -- upvalues: (copy) v_u_117
    if v_u_117.Value == true and p123:IsA("ParticleEmitter") then
        p123.Enabled = false
    end
end)
game.CollectionService:GetInstanceAddedSignal("Beam"):Connect(function(p124)
    -- upvalues: (copy) v_u_117
    if v_u_117.Value == true and p124:IsA("Beam") then
        p124.Enabled = false
    end
end)
v82(v_u_3.InfectParticlesFrame.TextButton, v_u_117)
local v125 = v_u_1:WaitForChild("Settings"):WaitForChild("MoneyEffectDisabled")
v82(v_u_3.MoneyEffectFrame.TextButton, v125)
local v_u_126 = v_u_1:WaitForChild("Settings"):WaitForChild("NoRadio")
if v_u_126.Value == true then
    game.SoundService.Radio.Volume = 0
else
    game.SoundService.Radio.Volume = 1
end
v_u_126.Changed:Connect(function()
    -- upvalues: (copy) v_u_126
    if v_u_126.Value == true then
        game.SoundService.Radio.Volume = 0
    else
        game.SoundService.Radio.Volume = 1
    end
end)
v82(v_u_3.MuteRadioFrame.TextButton, v_u_126)
local v127 = v_u_1:WaitForChild("Settings"):WaitForChild("NoMountainShake")
v82(v_u_3.NoMountainShakeFrame.TextButton, v127)
v_u_1:WaitForChild("Settings"):WaitForChild("ShiftLockPosition")
v_u_3.ShiftLockPosition.TextButton.MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_5, (copy) v_u_1
    if v_u_5.Value == "Mobile" then
        local v128 = game.ReplicatedStorage.GUIs.ShiftLockEditorGui:Clone()
        v128.Parent = v_u_1.PlayerGui
        v_u_1.PlayerGui.IntroGui.Enabled = false
        v128.Destroying:Once(function()
            -- upvalues: (ref) v_u_1
            v_u_1.PlayerGui.IntroGui.Enabled = true
        end)
    end
end)
local v129 = v_u_1:WaitForChild("Settings"):WaitForChild("SmileStareDisabled")
local _ = script.Parent
v82(v_u_3.SmilerHeadTurnFrame.TextButton, v129)
local v130 = v_u_1:WaitForChild("Settings"):WaitForChild("SkipIntro")
v11(v_u_3.SkipIntroFrame.TextButton, v130)
local v131 = v_u_1:WaitForChild("Settings"):WaitForChild("ShowChooseMap")
v11(v_u_3.ShowChooseMapFrame.TextButton, v131)
local v132 = v_u_1:WaitForChild("Settings"):WaitForChild("ShowAttackHitboxes")
v11(v_u_3.AttackHitboxesFrame.TextButton, v132)
local v_u_133 = v_u_1:WaitForChild("Settings"):WaitForChild("ShowServerPositions")
local v_u_134 = {}
local v_u_135 = nil
local function v_u_142() -- name: renderServerHitboxes
    -- upvalues: (ref) v_u_135, (copy) v_u_133, (copy) v_u_134, (copy) v_u_7
    if v_u_135 then
        v_u_135:Disconnect()
        v_u_135 = nil
    end
    if v_u_133.Value ~= false then
        v_u_135 = game.ReplicatedStorage.RemoteEvent.ServerHitbox.OnClientEvent:Connect(function(p136)
            -- upvalues: (ref) v_u_134, (ref) v_u_7
            for _, v137 in v_u_134 do
                v137:Destroy()
            end
            local v138 = v_u_134
            table.clear(v138)
            for _, v139 in p136 do
                local v140 = v_u_7:makeStat("Part", {
                    ["Shape"] = "Ball",
                    ["Anchored"] = true,
                    ["CanCollide"] = false,
                    ["CanQuery"] = false,
                    ["Color"] = nil,
                    ["Size"] = Vector3.new(1.5, 1.5, 1.5),
                    ["Material"] = nil,
                    ["Name"] = "ServerHitboxPart",
                    ["Position"] = nil,
                    ["Transparency"] = 0.8,
                    ["Parent"] = nil,
                    ["Color"] = BrickColor.Blue().Color,
                    ["Material"] = Enum.Material.Neon,
                    ["Position"] = v139,
                    ["Parent"] = workspace.Particles
                })
                local v141 = v_u_134
                table.insert(v141, v140)
            end
        end)
    end
end
v_u_142()
v_u_133.Changed:Connect(function()
    -- upvalues: (copy) v_u_133, (copy) v_u_142, (ref) v_u_135, (copy) v_u_134
    if v_u_133.Value == true then
        v_u_142()
    else
        if v_u_135 then
            v_u_135:Disconnect()
            v_u_135 = nil
        end
        for _, v143 in v_u_134 do
            v143:Destroy()
        end
        local v144 = v_u_134
        table.clear(v144)
    end
end)
v11(v_u_3.ServerPositionsFrame.TextButton, v_u_133)
local v145 = v_u_1:WaitForChild("Settings"):WaitForChild("GrabSound");
(function(p_u_146, p_u_147) -- name: setupSoundIdTextboxSettings
    -- upvalues: (copy) v_u_7, (copy) v_u_3, (copy) v_u_4
    local v_u_148 = p_u_147.Name
    local v_u_149 = nil
    p_u_146.Focused:Connect(function()
        -- upvalues: (copy) p_u_146
        p_u_146.PlaceholderText = "Enter Sound ID"
    end)
    p_u_146.FocusLost:Connect(function(p150)
        -- upvalues: (copy) p_u_146, (ref) v_u_149, (ref) v_u_7, (ref) v_u_3, (ref) v_u_4, (copy) v_u_148, (copy) p_u_147
        if p150 and p_u_146.Text ~= "" then
            local _ = p_u_146.Text
            local v151 = p_u_146.Text:gsub("%D+", "")
            local v152 = tonumber(v151)
            if v152 then
                if not v_u_149 then
                    v_u_149 = v_u_7:makeStat("Sound", {})
                end
                v_u_149.SoundId = "rbxassetid://" .. v152
                v_u_149.Name = "GrabSoundTester"
                v_u_149.Parent = game.SoundService
                v_u_149:Play()
                game.Debris:AddItem(v_u_149, v_u_149.TimeLength)
                v_u_149.Destroying:Once(function()
                    -- upvalues: (ref) v_u_149
                    v_u_149 = nil
                end)
                v_u_3.GrabSoundFrame.ResetButton.Visible = true
                p_u_146.Text = ""
                p_u_146.PlaceholderText = "Verifying..."
                v_u_4:FireServer(v_u_148, v152)
            else
                warn("id not a number! grab sound update refused.")
            end
        else
            if v_u_149 then
                v_u_149:Destroy()
                v_u_149 = nil
            end
            if p_u_147.Value ~= 0 then
                p_u_146.Text = p_u_147.Value
            end
            v_u_4:FireServer(v_u_148, 0)
            return
        end
    end)
    v_u_3.GrabSoundFrame.ResetButton.Activated:Connect(function()
        -- upvalues: (ref) v_u_149, (ref) v_u_3, (copy) p_u_146, (ref) v_u_4, (copy) v_u_148
        if v_u_149 then
            v_u_149:Destroy()
            v_u_149 = nil
        end
        v_u_3.GrabSoundFrame.ResetButton.Visible = false
        p_u_146.Text = ""
        p_u_146.PlaceholderText = "Enter Sound ID"
        v_u_4:FireServer(v_u_148, 0)
    end)
    if p_u_147.Value ~= 0 then
        p_u_146.Text = p_u_147.Value
        v_u_3.GrabSoundFrame.ResetButton.Visible = true
    end
    p_u_147.Changed:Connect(function()
        -- upvalues: (copy) p_u_147, (copy) p_u_146, (ref) v_u_3
        if p_u_147.Value ~= 0 then
            p_u_146.Text = p_u_147.Value
            v_u_3.GrabSoundFrame.ResetButton.Visible = true
        end
    end)
end)(v_u_3.GrabSoundFrame.TextBox, v145)
local v153 = v_u_1:WaitForChild("Settings"):WaitForChild("GiantHPBars")
local v_u_154 = v_u_1:WaitForChild("PlayerGui"):WaitForChild("BossHealthbars")
v_u_154.Enabled = v153.Value
v153.Changed:Connect(function(p155)
    -- upvalues: (ref) v_u_154, (copy) v_u_1
    v_u_154 = v_u_1:WaitForChild("PlayerGui"):WaitForChild("BossHealthbars")
    v_u_154.Enabled = p155
end)
v11(v_u_3.GiantHPBarsFrame.TextButton, v153)
local v_u_156 = v2:WaitForChild("BGVolume")
v78(v_u_3.BGVolumeFrame.Slider, v_u_156, 0, 100)
game.SoundService.BG.Volume = v_u_156.Value / 100
v_u_156.Changed:Connect(function(_)
    -- upvalues: (copy) v_u_156
    game.SoundService.BG.Volume = v_u_156.Value / 100
end)
local v_u_157 = v2:WaitForChild("SFXVolume")
v78(v_u_3.SFXVolumeFrame.Slider, v_u_157, 0, 100)
game.SoundService.SFX.Volume = v_u_157.Value / 100
v_u_157.Changed:Connect(function(_)
    -- upvalues: (copy) v_u_157
    game.SoundService.SFX.Volume = v_u_157.Value / 100
end)
local v158 = v_u_1:WaitForChild("Settings"):WaitForChild("EpsilepsyMode")
v11(v_u_3.EpsilepsyModeFrame.TextButton, v158)
