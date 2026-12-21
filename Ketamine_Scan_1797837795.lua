local v_u_1 = workspace.CurrentCamera
local v_u_2 = script.Parent
local v_u_3 = v_u_2:WaitForChild("ContainerList")
local v_u_4 = v_u_2:WaitForChild("PlayButton")
local _ = game.ReplicatedStorage.RemoteEvent.SettingsEvent
game:GetService("StarterGui")
local v_u_5 = game:GetService("RunService")
local v_u_6 = game:GetService("ReplicatedStorage"):WaitForChild("Configuration")
local v_u_7 = game:GetService("TweenService")
local v_u_8 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0)
local v_u_9 = require(game.ReplicatedStorage.Modules.GameInfo)
local v_u_10 = require(game.ReplicatedStorage.Modules.UIGraphics)
local v_u_11 = require(game.ReplicatedStorage.Modules.Utilities)
local v_u_12 = v_u_2:WaitForChild("CAMERA_CFRAME")
CFrame.new(-20.4276848, 7.12173033, 23.1981602, -0, 0, 1, 0, 1, -0, -1, 0, -0)
v_u_12.Value = v_u_9.GamemodeInfo[v_u_9.Universe:GetGamemode()].IntroCameraPos
local v_u_13 = game.Players.LocalPlayer
local v_u_14 = v_u_13:WaitForChild("Settings")
local v_u_15 = {
    ["leaving_intro"] = false,
    ["keep_backpack_off"] = true
}
local v_u_16 = v_u_5.Heartbeat:Connect(function()
    -- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_15, (copy) v_u_11
    if v_u_5:IsStudio() and v_u_6:WaitForChild("IntroEnabledInStudio").Value == false then
        return
    elseif v_u_15.keep_backpack_off then
        v_u_11:toggleBackpack(false)
    end
end)
local function v_u_19(p17) -- name: clearContainer
    -- upvalues: (copy) v_u_3
    for _, v18 in ipairs(v_u_3:GetChildren()) do
        if not v18:IsA("Frame") or v18.Name == p17 then
            continue
        end
        v18.Visible = false
    end
end
for _, v_u_20 in ipairs(v_u_2:GetChildren()) do
    if not v_u_20:IsA("ImageButton") or v_u_20.Name == "PlayButton" then
        continue
    end
    local v_u_21 = v_u_20.Size
    v_u_20.MouseButton1Down:Connect(function()
        -- upvalues: (copy) v_u_7, (copy) v_u_20, (copy) v_u_21
        v_u_7:Create(v_u_20, TweenInfo.new(0.5, Enum.EasingStyle.Back), {
            ["Size"] = v_u_21 + UDim2.fromOffset(2, 2)
        }):Play()
    end)
    v_u_20.MouseButton1Up:Connect(function()
        -- upvalues: (copy) v_u_7, (copy) v_u_20, (copy) v_u_21
        local v22 = {
            ["Size"] = v_u_21
        }
        v_u_7:Create(v_u_20, TweenInfo.new(0.5, Enum.EasingStyle.Back), v22):Play()
    end)
    v_u_20.MouseLeave:Connect(function()
        -- upvalues: (copy) v_u_7, (copy) v_u_20, (copy) v_u_21
        local v23 = {
            ["Size"] = v_u_21
        }
        v_u_7:Create(v_u_20, TweenInfo.new(0.5, Enum.EasingStyle.Back), v23):Play()
    end)
end
local v24, v25 = pcall(function()
    -- upvalues: (copy) v_u_4
    game:GetService("GamepadService"):EnableGamepadCursor(v_u_4)
end)
if not v24 then
    warn(v25)
end
if not v_u_5:IsStudio() or v_u_5:IsStudio() and v_u_6:WaitForChild("IntroEnabledInStudio").Value == true then
    v_u_2.Enabled = true
end
local v_u_26 = v_u_2:WaitForChild("GamemodesButton").TextLabel.Text
v_u_2:WaitForChild("GamemodesButton").MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_15, (copy) v_u_13, (copy) v_u_9, (copy) v_u_19, (copy) v_u_10, (copy) v_u_3, (copy) v_u_2, (copy) v_u_26
    if v_u_15.leaving_intro then
        return
    else
        game.Players.LocalPlayer.PlayerGui.GameModesGui.MainFrame.CloseButton.Visible = false
        if v_u_13.Stats.Level.Value >= v_u_9.gameModeLevelGate then
            v_u_19("Gamemodes")
            v_u_10:introButtonVisibility(false)
            game.StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.Chat, false)
            v_u_13.PlayerGui.GameModesGui.MainFrame.Visible = true
            v_u_10:Open(v_u_3:WaitForChild("Gamemodes"), "PopUp")
            return
        elseif v_u_13.DataLoaded.Value == true then
            v_u_2.GamemodesButton.TextLabel.Text = "Level Too Low!"
            v_u_2.GamemodesButton.TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
            wait(1)
            v_u_2.GamemodesButton.TextLabel.Text = v_u_26
            v_u_2.GamemodesButton.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            v_u_2.GamemodesButton.TextLabel.Text = "Data Loading!"
            v_u_2.GamemodesButton.TextLabel.TextColor3 = Color3.fromRGB(255, 0, 0)
            wait(1)
            v_u_2.GamemodesButton.TextLabel.Text = v_u_26
            v_u_2.GamemodesButton.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
    end
end)
v_u_2:WaitForChild("FAQButton").MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_19, (copy) v_u_10, (copy) v_u_3
    v_u_19("FAQ")
    v_u_10:Open(v_u_3:WaitForChild("FAQ"), "PopUp")
    v_u_10:introButtonVisibility(false)
end)
v_u_2:WaitForChild("SettingsButton").MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_19, (copy) v_u_10, (copy) v_u_3
    v_u_19("Settings")
    v_u_10:Open(v_u_3:WaitForChild("Settings"), "PopUp")
    v_u_10:introButtonVisibility(false)
end)
v_u_2:WaitForChild("FeedbackButton").MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_19, (copy) v_u_10, (copy) v_u_3
    v_u_19("Feedback")
    v_u_10:Open(v_u_3:WaitForChild("Feedback"), "PopUp")
    v_u_10:introButtonVisibility(false)
end)
v_u_2:WaitForChild("UpdateLogButton").MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_19, (copy) v_u_2, (copy) v_u_10, (copy) v_u_3
    v_u_19("UpdateLog")
    v_u_2.UpdateLogButton.Circle.Visible = false
    v_u_10:Open(v_u_3:WaitForChild("UpdateLog"), "PopUp")
end)
v_u_2:WaitForChild("CreditsButton").MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_19, (copy) v_u_10, (copy) v_u_3
    v_u_19("Credits")
    v_u_10:Open(v_u_3:WaitForChild("Credits"), "PopUp")
    v_u_10:introButtonVisibility(false)
end)
v_u_10:setupButtonHint(v_u_2.FAQButton, "FAQ")
v_u_10:setupButtonHint(v_u_2.SettingsButton, "Settings")
v_u_10:setupButtonHint(v_u_2.FeedbackButton, "Feedback")
v_u_10:setupButtonHint(v_u_2.UpdateLogButton, "Update Log")
v_u_10:setupButtonHint(v_u_2.CreditsButton, "Credits")
local v_u_27 = v_u_2:WaitForChild("PassesFrame")
for _, v_u_28 in { "ColorsGP", "FacesGP", "TeamAvatarGP" } do
    v_u_27:WaitForChild(v_u_28).MouseButton1Click:Connect(function()
        -- upvalues: (copy) v_u_19, (copy) v_u_28, (copy) v_u_10, (copy) v_u_3, (copy) v_u_27
        v_u_19(v_u_28)
        v_u_10:introButtonVisibility(false)
        if v_u_3[v_u_28].Visible then
            if v_u_3[v_u_28].Visible then
                v_u_3[v_u_28].Visible = false
                v_u_10:introButtonVisibility(true)
            end
        else
            v_u_10:Open(v_u_3:WaitForChild(v_u_28), "PopUp")
            v_u_27.Visible = true
        end
    end)
end
function runIntro(p29) -- name: runIntro
    -- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_2, (copy) v_u_1, (copy) v_u_12, (copy) v_u_15, (copy) v_u_7, (copy) v_u_8, (copy) v_u_13, (ref) v_u_16, (copy) v_u_11, (copy) v_u_4, (copy) v_u_14
    local v_u_30 = {}
    if not v_u_5:IsStudio() or v_u_5:IsStudio() and v_u_6:WaitForChild("IntroEnabledInStudio").Value == true then
        for _, v31 in pairs(v_u_2.Parent:GetChildren()) do
            if not v31:IsA("ScreenGui") or (v31.Enabled ~= true or (v31 == v_u_2 or (v31.Name == "Chat" or (v31.Name == "ServerShutdownGui" or (v31.Name == "GamemodeSwitchingGui" or (v31.Name == "GameModesGui" or (v31.Name == "GameModesSurfaceGui" or v31.Name == "BossHealthbars"))))))) then
                continue
            end
            v31.Enabled = false
            table.insert(v_u_30, v31)
        end
        local v32 = v_u_1
        workspace:WaitForChild((tostring(v32)))
        wait(0.1)
        v_u_1.CameraType = Enum.CameraType.Scriptable
        v_u_1.CFrame = v_u_12.Value
    end
    local v_u_33 = nil
    local function v_u_47() -- name: finishIntro
        -- upvalues: (ref) v_u_15, (ref) v_u_33, (ref) v_u_2, (ref) v_u_7, (ref) v_u_8, (ref) v_u_13, (ref) v_u_1, (ref) v_u_12, (ref) v_u_16, (ref) v_u_11, (copy) v_u_30, (ref) v_u_6
        v_u_15.leaving_intro = true
        if v_u_33 then
            v_u_33:Disconnect()
            v_u_33 = nil
        end
        local v34 = v_u_2.FadeScreen
        local v35 = v_u_7:Create(v34, v_u_8, {
            ["BackgroundTransparency"] = 0
        })
        local v_u_36 = v_u_7:Create(v34, v_u_8, {
            ["BackgroundTransparency"] = 1
        })
        v35:Play()
        game:GetService("GamepadService"):DisableGamepadCursor()
        wait(0.75)
        repeat
            wait()
        until v_u_13.Character and v_u_13.Character:FindFirstChild("Head")
        v_u_1.CFrame = CFrame.new(v_u_13.Character.Head.Position, (v_u_12.Value * CFrame.new(0, -2, 0)).Position) * CFrame.Angles(-0.39269908169872414, 0, 0)
        v_u_1.CameraType = Enum.CameraType.Custom
        if v_u_13.Character and v_u_13.Character:FindFirstChild("Humanoid") then
            v_u_1.CameraSubject = v_u_13.Character.Humanoid
        end
        if v_u_16 then
            v_u_15.keep_backpack_off = false
            v_u_16:Disconnect()
            v_u_16 = nil
            v_u_11:toggleBackpack(true)
        end
        for _, v37 in pairs(v_u_30) do
            v37.Enabled = true
        end
        for _, v38 in pairs(v_u_2:GetChildren()) do
            if v38 == v34 or not v38:IsA("GuiBase") then
                continue
            end
            v38.Visible = false
        end
        v_u_36:Play()
        v_u_36.Completed:Connect(function()
            -- upvalues: (ref) v_u_2, (ref) v_u_36, (ref) v_u_15
            v_u_2.Enabled = false
            if v_u_36 then
                v_u_36 = nil
            end
            v_u_15.leaving_intro = false
        end)
        local v_u_39 = v_u_6.CurrentEventId.Value
        local v40, v41 = pcall(function()
            -- upvalues: (copy) v_u_39
            return game:GetService("SocialService"):GetExperienceEventAsync(v_u_39)
        end)
        if v40 and v41 then
            if not (v41.HasStarted or v41.HasEnded) then
                local v_u_42, v_u_43 = pcall(function()
                    -- upvalues: (copy) v_u_39
                    return game:GetService("SocialService"):GetEventRsvpStatusAsync(v_u_39)
                end)
                task.spawn(function()
                    -- upvalues: (ref) v_u_13, (copy) v_u_42, (copy) v_u_43, (copy) v_u_39
                    repeat
                        task.wait()
                    until v_u_13:WaitForChild("DataLoaded").Value
                    if v_u_42 and (v_u_43 == Enum.RsvpStatus.None and v_u_13.Settings.LastGamePageEvent.Value ~= v_u_39) then
                        local function v44()
                            -- upvalues: (ref) v_u_39
                            return game:GetService("SocialService"):PromptRsvpToEventAsync(v_u_39)
                        end
                        local v45, v46 = pcall(v44)
                        if not v45 then
                            return
                        end
                        local _ = v46 == Enum.RsvpStatus.None
                        game.ReplicatedStorage.RemoteEvent.EventPageEvent:FireServer()
                    end
                end)
            end
        else
            return
        end
    end
    v_u_33 = v_u_4.MouseButton1Click:Connect(function()
        -- upvalues: (copy) v_u_47
        v_u_47()
    end)
    if not v_u_5:IsStudio() or v_u_5:IsStudio() and v_u_6:WaitForChild("IntroEnabledInStudio").Value == true then
        local v48 = v_u_1
        workspace:WaitForChild((tostring(v48)))
        wait(0.1)
        v_u_1.CameraType = Enum.CameraType.Scriptable
        v_u_1.CFrame = v_u_12.Value
    end
    repeat
        task.wait()
    until v_u_13:WaitForChild("DataLoaded").Value == true
    if p29 and v_u_14:WaitForChild("SkipIntro").Value then
        v_u_47()
    end
end
runIntro(true)
v_u_2:GetPropertyChangedSignal("Enabled"):Connect(function()
    -- upvalues: (copy) v_u_3, (copy) v_u_2
    if not v_u_3.Settings.Visible then
        if v_u_2.Enabled == true then
            runIntro()
            for _, v49 in pairs(v_u_2:GetChildren()) do
                if v49 == v_u_2.FadeScreen or not v49:IsA("GuiBase") then
                    continue
                end
                v49.Visible = true
            end
        end
    end
end)
