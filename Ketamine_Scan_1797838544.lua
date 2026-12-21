local v_u_1 = game.ReplicatedStorage.RemoteEvent.ClubRadio
local v_u_2 = game.Players.LocalPlayer
local v_u_3 = require(game.ReplicatedStorage.Modules.DraggableObject)
local v_u_4 = require(game.ReplicatedStorage.Modules.Utilities)
require(game.ReplicatedStorage.Modules.UIGraphics)
require(game.ReplicatedStorage.Modules.Marketplace)
local v_u_5 = require(game.ReplicatedStorage.Modules.GameAnalyticsClient)
local v_u_6 = require(game.StarterGui.MenuGui.ContainerList.Hybrid.ShopUtil)
local v_u_7 = nil
local v_u_8 = game.Players.LocalPlayer
function request(p_u_9, p10) -- name: request
    -- upvalues: (ref) v_u_7, (copy) v_u_2, (copy) v_u_1, (copy) v_u_3, (copy) v_u_4, (copy) v_u_5, (copy) v_u_6, (copy) v_u_8
    if p_u_9 == "Radio" then
        if v_u_7 then
            v_u_7:Destroy()
        end
        chooseSong()
    elseif p_u_9 == "Textbox" then
        if v_u_2.PlayerGui:FindFirstChild("TextboxRequest") then
            v_u_2.PlayerGui.TextboxRequest:Destroy()
        end
        local v_u_11 = script:WaitForChild("TextboxRequest"):Clone()
        v_u_11.Parent = v_u_2.PlayerGui
        if p10.Title then
            v_u_11.MF.TitleLabel.Text = p10.Title
            v_u_11.MF.TextBox.FocusLost:Connect(function(p12)
                -- upvalues: (ref) v_u_1, (copy) p_u_9, (copy) v_u_11
                if p12 then
                    v_u_1:FireServer(p_u_9, v_u_11.MF.TextBox.Text)
                    if v_u_11 then
                        v_u_11:Destroy()
                    end
                end
            end)
            v_u_11.MF.TitleLabel.CloseButton.MouseButton1Click:Connect(function()
                -- upvalues: (copy) v_u_11
                if v_u_11 then
                    v_u_11:Destroy()
                end
            end)
            return
        end
    elseif p_u_9 == "TextFrame" then
        if v_u_2.PlayerGui:FindFirstChild("TextFrame") then
            v_u_2.PlayerGui.TextFrame:Destroy()
        end
        local v_u_13 = script:WaitForChild("TextFrame"):Clone()
        v_u_13.ResetOnSpawn = false
        v_u_13.Parent = v_u_2.PlayerGui
        if p10.Title then
            if p10.ScrollingFrame then
                local v14 = Instance.new("ScrollingFrame")
                for _, v15 in pairs({ "BackgroundTransparency", "BackgroundColor3" }) do
                    v14[v15] = v_u_13.MF[v15]
                end
                for _, v16 in pairs(v_u_13.MF:GetChildren()) do
                    if v16.Name ~= "TitleLabel" then
                        continue
                    end
                    v16.Parent = v14
                end
                v14.Parent = v_u_13.MF
                v14.Size = UDim2.new(1, 0, 1, 0)
                v14.Name = "MainContentFrame"
                v14.CanvasSize = UDim2.new(0, 0, 10, 0)
                v14.TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
                v14.TitleLabel.TextYAlignment = Enum.TextYAlignment.Top
                v14.TitleLabel.Size = UDim2.new(1, -20, 1, -20)
                v14.TitleLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
            end
            local v_u_17 = v_u_3.new(v_u_13.MF)
            v_u_17:Enable()
            v_u_13.MF:FindFirstChild("TitleLabel", true).Text = p10.Title
            local v18 = v_u_13.MF
            local v19 = UDim2.new
            local v20 = p10.Size or {
                0.25,
                0,
                0.177,
                0
            }
            v18.Size = v19(table.unpack(v20))
            local v21 = v_u_13.MF
            local v22 = UDim2.new
            local v23 = p10.Position or {
                0.325,
                -10,
                0.814,
                0
            }
            v21.Position = v22(table.unpack(v23))
            v_u_13.MF.CloseButton.MouseButton1Click:Connect(function()
                -- upvalues: (ref) v_u_17, (copy) v_u_13
                v_u_17:Disable()
                v_u_17 = nil
                if v_u_13 then
                    v_u_13:Destroy()
                end
            end)
            return
        end
    elseif p_u_9 == "Vignette" then
        if v_u_2.PlayerGui:FindFirstChild("Vignette") then
            v_u_2.PlayerGui.Vignette:Destroy()
        end
        local v24 = game.ReplicatedStorage.GUIs.Vignette:Clone()
        v24.Parent = v_u_2.PlayerGui
        if p10 and v24:FindFirstChild("DataReceiver") then
            v24.DataReceiver:Fire(p10)
            return
        end
    elseif p_u_9 == "Timer" then
        if v_u_2.PlayerGui:FindFirstChild("AdminTimerFrame") then
            v_u_2.PlayerGui.AdminTimerFrame:Destroy()
        end
        local v_u_25 = script:WaitForChild("TextFrame"):Clone()
        v_u_25.Name = "AdminTimerFrame"
        v_u_25.ResetOnSpawn = false
        v_u_25.Parent = v_u_2.PlayerGui
        if p10.Title then
            local v_u_26 = v_u_3.new(v_u_25.MF)
            v_u_26:Enable()
            local v27 = v_u_25.MF
            local v28 = UDim2.new
            local v29 = p10.Size or {
                0.25,
                0,
                0.177,
                0
            }
            v27.Size = v28(table.unpack(v29))
            local v30 = v_u_25.MF
            local v31 = UDim2.new
            local v32 = p10.Position or {
                0.5,
                0,
                0.714,
                0
            }
            v30.Position = v31(table.unpack(v32))
            v_u_25.MF.CloseButton.MouseButton1Click:Connect(function()
                -- upvalues: (ref) v_u_26, (copy) v_u_25
                v_u_26:Disable()
                v_u_26 = nil
                if v_u_25 then
                    v_u_25:Destroy()
                end
            end)
            local v33 = p10.Title
            local v34 = p10.S
            while os.time() - v34 < tonumber(v33) and (v_u_25 and (v_u_25.Parent ~= nil and v_u_25:FindFirstChild("MF"))) do
                wait()
                local v35 = v_u_25.MF:FindFirstChild("TitleLabel", true)
                local v36 = v_u_4
                local v37 = v34 + tonumber(v33) - os.time()
                v35.Text = tostring(v36:secondstominutes(v37))
            end
            if v_u_25 then
                v_u_25:Destroy()
            end
            return
        end
    else
        if p_u_9 == "WeaponsShop" then
            repeat
                task.wait()
            until v_u_2:WaitForChild("DataLoaded").Value
            local v38 = v_u_2.PlayerGui.MenuGui
            local v39 = v38.ContainerList.Hybrid.Shop
            local v40 = v38.ContainerList.Hybrid.Inventory
            v39:WaitForChild("ThirdFrame")
            v39.ButtonBar:WaitForChild("Main Weapon")
            v40.Visible = false
            v_u_5:addDesignEvent(v_u_2.UserId, {
                ["eventId"] = "UI:Weapons1stAccess:Vendor"
            })
            for _, v41 in pairs(v39:GetChildren()) do
                if not v41.Name:match("Frame") or (not v41:IsA("Frame") or v41.Name == "MainFrame") then
                    continue
                end
                for _, v42 in pairs(v41:GetChildren()) do
                    if not v42:IsA("ScrollingFrame") then
                        continue
                    end
                    v42.Visible = false
                end
                v41.Visible = false
            end
            v39.Visible = true
            v38.CurrentButton.Value = "Shop"
            v39.TitleLabel.Back.Visible = true
            v39.MainFrame.Visible = false
            v39.SecondFrame.Visible = true
            for _, v43 in v39.SecondFrame:GetChildren() do
                if not v43:IsA("ScrollingFrame") then
                    continue
                end
                v43.Visible = false
            end
            v39.SecondFrame["Main Weapon"].Visible = true
            v39.ThirdFrame.Visible = false
            v_u_6:displayMainWeaponFrame(v_u_8, v39)
            return
        end
        if v_u_2.PlayerGui:FindFirstChild(p_u_9) and (typeof(p10) == "table" and p10.Mode == "Delete") then
            v_u_2.PlayerGui[p_u_9]:Destroy()
            return
        end
        if game.ReplicatedStorage.GUIs:FindFirstChild(p_u_9) and (not p10 or p10 and p10.Mode ~= "Delete") then
            local v44 = game.ReplicatedStorage.GUIs[p_u_9]:Clone()
            v44.Parent = v_u_2.PlayerGui
            if p10 and v44:FindFirstChild("DataReceiver") then
                v44.DataReceiver:Fire(p10)
                return
            end
        elseif p_u_9 == "deleteall" then
            v_u_2.PlayerGui:ClearAllChildren()
            return
        end
    end
end
v_u_1.OnClientEvent:Connect(function(p45, p46)
    request(p45, p46)
end)
script.Request.Event:Connect(function(p47, p48)
    request(p47, p48)
end)
local v_u_49 = require(game.ReplicatedStorage.Modules.GameInfo)
function chooseSong() -- name: chooseSong
    -- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_49, (ref) v_u_7
    if not v_u_2.PlayerGui:FindFirstChild("ChooseSongGui") then
        local v_u_50 = script.ChooseSongGui:Clone()
        local v51 = v_u_50.Frame.TextButton
        local v_u_52 = v_u_50.Frame.TextBox
        v51.MouseButton1Click:Connect(function()
            -- upvalues: (ref) v_u_1, (copy) v_u_52, (copy) v_u_50
            local v53 = v_u_1
            local v54 = v_u_52.Text
            v53:FireServer((tonumber(v54)))
            v_u_50:Destroy()
        end)
        for _, v_u_55 in v_u_50.Frame.SuggestionsFrame:GetChildren() do
            if v_u_55:FindFirstChild("GamemodeTag") and v_u_49.Universe:GetGamemode() ~= v_u_55.GamemodeTag.Value then
                v_u_55.Visible = false
            end
            if not v_u_55:IsA("ImageButton") then
                continue
            end
            v_u_55.MouseButton1Click:Connect(function()
                -- upvalues: (copy) v_u_52, (copy) v_u_55
                v_u_52.Text = v_u_55.TextLabel.Sound.SoundId:gsub("%D", "")
            end)
        end
        v_u_50.Parent = v_u_2.PlayerGui
        v_u_7 = v_u_50
    end
end
