local v_u_1 = game.Players.LocalPlayer
v_u_1:WaitForChild("PlayerGui")
local v_u_2 = require(game.ReplicatedStorage.Modules.Marketplace)
local v_u_3 = require(game.ReplicatedStorage.Modules.ViewportFrameUtil)
local v_u_4 = require(game.ReplicatedStorage.Modules.Utilities)
local v_u_5 = require(game.ReplicatedStorage.Modules.GameInfo)
local v_u_6 = require(script.Parent.Parent.Parent.Parent.ShopUtil)
local v_u_7 = game.ReplicatedStorage.RemoteEvent.InventoryEvent
local v_u_8 = {}
local v_u_9 = {}
local v_u_10 = {}
local v_u_11 = {}
local v_u_12 = script.Parent
local v_u_13 = v_u_12.Parent
local _ = v_u_12.Parent.Size
local _ = v_u_13.Parent
local v_u_14 = v_u_13:WaitForChild("WeaponFrame")
local v_u_15 = v_u_13:WaitForChild("RegularFrame")
local v_u_16 = v_u_13:WaitForChild("EmoteFrame")
local v_u_17 = game:GetService("TweenService")
local v_u_18 = nil
local v_u_19 = nil
local v_u_20 = nil
local v_u_21 = nil
local v_u_22 = v_u_13:WaitForChild("UIAspectRatioConstraint")
function updatemBuyButton(p23, p24) -- name: updatemBuyButton
    -- upvalues: (copy) v_u_12
    v_u_12.EquipLabel.Visible = false
    v_u_12.PriceLabel.Visible = false
    v_u_12.Position = UDim2.new(0.5, 0, 0.91, 0)
    if p23 == "EquipLabel" then
        v_u_12.EquipLabel.Visible = true
        v_u_12.EquipLabel.Text = p24
    elseif p23 == "PriceLabel" then
        v_u_12.PriceLabel.Visible = true
        v_u_12.PriceLabel.Text = p24
        v_u_12.PriceLabel.ImageLabel.Position = UDim2.new(0.5, v_u_12.PriceLabel.TextBounds.X / 2 + 5, 0.5, 0)
    end
end
local v_u_25 = 0
function update(p26, p27, p28) -- name: update
    -- upvalues: (ref) v_u_19, (ref) v_u_20, (ref) v_u_21, (copy) v_u_1, (copy) v_u_2, (ref) v_u_18, (ref) v_u_25, (copy) v_u_12, (copy) v_u_16, (copy) v_u_9, (copy) v_u_10, (copy) v_u_11, (copy) v_u_22, (copy) v_u_13, (copy) v_u_15, (copy) v_u_14, (copy) v_u_17, (copy) v_u_6, (copy) v_u_5, (copy) v_u_8, (copy) v_u_4, (copy) v_u_3, (copy) v_u_7
    v_u_19 = p26
    v_u_20 = p27
    v_u_21 = p28
    local v29 = v_u_19.Primary
    local v30 = v_u_19.Secondary
    local v31 = v_u_19.Tertiary
    local v32 = v_u_19.Quaternary
    local v33 = v_u_19.Quinary
    local v_u_34 = v_u_19.Item
    local v35 = v_u_19.Mode
    local v36 = v_u_1:FindFirstChild("Marketplace")
    local v37 = nil
    if v36 and (typeof(v_u_34) == "string" and (typeof(v29) == "string" and typeof(v35) == "string")) then
        local v38 = nil
        local v39
        if v_u_2.Inventory[v29] then
            v39 = v_u_2.Inventory[v29]
            v37 = v36:FindFirstChild(v29)
            if v39[v30] and typeof(v30) == "string" then
                v39 = v39[v30]
                v37 = v37:FindFirstChild(v30)
                if v39[v31] and typeof(v31) == "string" then
                    v39 = v39[v31]
                    v37 = v37:FindFirstChild(v31)
                    if v39[v32] and typeof(v32) == "string" then
                        v39 = v39[v32]
                        v37 = v37:FindFirstChild(v32)
                        if v39[v33] and typeof(v33) == "string" then
                            v39 = v39[v33]
                            v37 = v37:FindFirstChild(v33)
                        end
                    end
                end
            end
        else
            v39 = nil
        end
        if v39 and v37 then
            for _, v40 in pairs(v39) do
                if typeof(v40) ~= "table" or v40.Name ~= v_u_34 then
                    continue
                end
                v38 = v40
            end
            local v_u_41
            if v37 == nil then
                v_u_41 = false
            else
                v_u_41 = v37:FindFirstChild("Equipped")
            end
            if v38 and (v_u_41 and v37:FindFirstChild(v_u_34).Value == true) then
                if v_u_18 then
                    v_u_18:Disconnect()
                    v_u_18 = nil
                end
                if v_u_41.Value == v_u_34 then
                    updatemBuyButton("EquipLabel", "EQUIPPED")
                else
                    updatemBuyButton("EquipLabel", "EQUIP")
                end
                v_u_18 = v_u_41.Changed:Connect(function()
                    -- upvalues: (copy) v_u_41, (copy) v_u_34, (ref) v_u_25, (ref) v_u_21, (ref) v_u_12
                    if v_u_41.Value == v_u_34 then
                        updatemBuyButton("EquipLabel", "EQUIPPED")
                        if v_u_25 == 0 then
                            local v42 = v_u_21
                            if tostring(v42) == "Main Weapon" then
                                local v_u_43 = tick()
                                v_u_25 = v_u_43
                                local v_u_44 = 3
                                coroutine.wrap(function()
                                    -- upvalues: (copy) v_u_44, (ref) v_u_25, (copy) v_u_43
                                    wait(v_u_44)
                                    if v_u_25 == v_u_43 then
                                        v_u_25 = 0
                                    end
                                end)()
                                v_u_12.WeaponTip.Visible = true
                                coroutine.wrap(function()
                                    -- upvalues: (ref) v_u_12
                                    wait(3)
                                    v_u_12.WeaponTip.Visible = false
                                end)()
                                return
                            end
                        end
                    else
                        updatemBuyButton("EquipLabel", "EQUIP")
                    end
                end)
            end
        end
    end
    for _, v45 in v_u_16:GetDescendants() do
        if v45:IsA("ViewportFrame") then
            v45:Destroy()
        else
            if not (v45:IsA("TextButton") and v45.Name:lower():match("emote_")) then
                continue
            end
            v45:Destroy()
        end
    end
    local v46 = v_u_9
    table.clear(v46)
    local v47 = v_u_10
    table.clear(v47)
    for v48, _ in v_u_11 do
        v_u_11[v48]:Disconnect()
        v_u_11[v48] = nil
    end
    v_u_12.Visible = true
    local v49 = v_u_21
    if tostring(v49) == "Main Weapon" then
        v_u_12.TextScaled = false
        v_u_22.Parent = nil
        v_u_13.AnchorPoint = Vector2.new(0, 0)
        v_u_13.Position = UDim2.fromScale(0.51, 0.25)
        v_u_13.Size = UDim2.fromScale(0.455, 0.7)
        v_u_15.Visible = false
        v_u_14.Visible = true
        v_u_16.Visible = false
        local v50 = game.ReplicatedStorage.RemoteFunctions.RequestWeaponData:InvokeServer()
        if v50 then
            local v51 = {
                "SpeedFrame",
                "DurabilityFrame",
                "DamageFrame",
                "StunFrame"
            }
            for v52 = 1, 4 do
                local v53 = v50[v_u_20.Name][v52]
                if v53 == "N/A" or v53 == nil then
                    v_u_14.StatsFrame[v51[v52]].Visible = false
                else
                    v_u_14.StatsFrame[v51[v52]].Visible = true
                    if v52 == 1 then
                        local v54 = v_u_17
                        local v55 = v_u_14.StatsFrame[v51[v52]].StatBar.StatBar
                        local v56 = TweenInfo.new(0.5)
                        local v57 = {}
                        local v58 = UDim2.fromScale
                        local v59 = v50[v_u_20.Name][1]
                        local v60 = v50.HighestSpeed
                        local v61 = v50.LowestSpeed
                        v57.Size = v58((v59 - v60) * 0.8 / (v61 - v60) + 0.1, 1)
                        v54:Create(v55, v56, v57):Play()
                    elseif v52 == 2 then
                        v_u_17:Create(v_u_14.StatsFrame[v51[v52]].StatBar.StatBar, TweenInfo.new(0.5), {
                            ["Size"] = UDim2.fromScale(v50[v_u_20.Name][2] / v50.HighestDurability, 1)
                        }):Play()
                    elseif v52 == 3 then
                        v_u_17:Create(v_u_14.StatsFrame[v51[v52]].StatBar.StatBar, TweenInfo.new(0.5), {
                            ["Size"] = UDim2.fromScale(v50[v_u_20.Name][3] / v50.HighestDamage, 1)
                        }):Play()
                    else
                        if v52 ~= 4 then
                            continue
                        end
                        v_u_17:Create(v_u_14.StatsFrame[v51[v52]].StatBar.StatBar, TweenInfo.new(0.5), {
                            ["Size"] = UDim2.fromScale(v50[v_u_20.Name][4] / v50.HighestStun, 1)
                        }):Play()
                    end
                end
            end
        end
        v_u_14.MainTitle.Text = v_u_19.Item
        v_u_14.ImageLabel.Image = v_u_20.Texture or ""
        v_u_14.DescriptionFrame.Description.Text = v_u_20.Description or "..."
        return
    else
        local v62 = v_u_21
        if tostring(v62) == "Emotes" then
            v_u_12.Visible = false
            v_u_13.AnchorPoint = Vector2.new(0.5, 0.5)
            v_u_13.Position = UDim2.fromScale(0.5, 0.5)
            v_u_13.Size = v_u_6:getConfirmFrameSize()
            v_u_16.Visible = true
            v_u_14.Visible = false
            v_u_15.Visible = false
            v_u_16.MainTitle.Text = ("Equip %*"):format(v_u_19.Item)
            local v63 = v_u_9
            table.clear(v63)
            local v64 = v_u_10
            table.clear(v64)
            local v65 = v_u_1.Stats[v_u_5.GamePassIDs.doubleEmotesID].Value ~= true and 4 or v_u_5.DoubleEmoteSlots
            local v72 = (function(p66, p67) -- name: parseEmoteSlots
                local v68 = string.split(p66, ",")
                local v69 = v68[1] == "Default" and {
                    "Sit",
                    "Sit 2",
                    "Sit 3",
                    "Swinging"
                } or v68
                for v70 = #v69 + 1, p67 do
                    v69[v70] = ""
                end
                for v71 = #v69, p67 + 1, -1 do
                    v69[v71] = nil
                end
                return v69
            end)(v36.Animations.Emotes.Equipped.Value, v65)
            for v73 = 1, v65 do
                local v74 = v72[v73]
                local v75 = nil
                for _, v76 in v_u_2.Inventory.Animations.Emotes do
                    if v76.Name ~= v74 then
                        continue
                    end
                    v75 = v76
                end
                local v77 = script.EmoteButton:Clone()
                v77.Name = "Emote_" .. tostring(v73)
                v77.Parent = v_u_16
                local v78 = (v73 - 1) / v65 * 360 - 90
                local v79 = math.rad(v78)
                local v80 = v_u_16.MainButton.Position
                local v81 = v80.X.Scale + math.cos(v79) * 0.3
                local v82 = v80.Y.Scale + math.sin(v79) * 0.3
                v77.Position = UDim2.fromScale(v81, v82)
                if v75 then
                    if not v_u_8[v74] then
                        v_u_8[v74] = v_u_4:makeStat("Animation", {
                            ["AnimationId"] = v75.AnimationId
                        })
                    end
                    local v83, v84 = v_u_3:createViewportAnimation(v77, v_u_8[v74], nil)
                    v84.Looped = true
                    v83.BackgroundTransparency = 1
                    v83.Size = UDim2.new(0.9, 0, 0.9, 0)
                    v84:AdjustSpeed(1)
                    v_u_9[v73] = v75
                    v_u_10[v73] = v84
                else
                    v77.Text = "+"
                end
            end
            for _, v85 in v_u_16:GetChildren() do
                if not v85.Name:lower():match("emote_") then
                    continue
                end
                local v86 = string.reverse(v85.Name)
                local v_u_87 = tonumber(v86:sub(1, 1))
                v_u_11["me_" .. v_u_87] = v85.MouseEnter:Connect(function()
                    -- upvalues: (ref) v_u_9, (copy) v_u_87, (ref) v_u_10, (ref) v_u_16
                    if v_u_9[v_u_87] then
                        v_u_10[v_u_87]:Play()
                        v_u_16.MainButton.Text = v_u_9[v_u_87].Name
                    end
                end)
                v_u_11["ml_" .. v_u_87] = v85.MouseLeave:Connect(function()
                    -- upvalues: (ref) v_u_10, (copy) v_u_87
                    if v_u_10[v_u_87] then
                        v_u_10[v_u_87]:Stop()
                    end
                end)
                v_u_11["mb1_" .. v_u_87] = v85.MouseButton1Click:Connect(function()
                    -- upvalues: (ref) v_u_19, (copy) v_u_87, (ref) v_u_7, (ref) v_u_13, (ref) v_u_21, (ref) v_u_9
                    v_u_19.EmoteIdx = v_u_87
                    v_u_19.Mode = "Equip"
                    v_u_7:FireServer(v_u_19)
                    v_u_13.Visible = false
                    if v_u_21 then
                        v_u_21.Visible = true
                    end
                    if v_u_9[v_u_87] then
                        local v88 = v_u_87
                        game.ReplicatedStorage.Bindable.MessageEvent:Fire(v_u_19.Item .. " equipped in slot " .. tostring(v88), nil, {
                            ["Time"] = 2
                        })
                    end
                end)
            end
        else
            v_u_22.Parent = v_u_13
            v_u_12.TextScaled = true
            v_u_13.AnchorPoint = Vector2.new(0.5, 0.5)
            v_u_13.Position = UDim2.fromScale(0.5, 0.5)
            v_u_13.Size = v_u_6:getConfirmFrameSize()
            v_u_15.Visible = true
            v_u_14.Visible = false
            v_u_16.Visible = false
            v_u_15.MainTitle.Text = v_u_19.Item or ""
            v_u_15.ImageLabel.Image = v_u_20.Texture or ""
            v_u_15.ImageLabel.ImageColor3 = v_u_20.ImageColor3 and v_u_4:TableToRGB(v_u_20.ImageColor3) or Color3.new(1, 1, 1)
        end
    end
end
v_u_13:WaitForChild("Update").Event:Connect(update)
v_u_12.MouseButton1Click:Connect(function()
    -- upvalues: (ref) v_u_19, (copy) v_u_7
    v_u_19.Mode = "Equip"
    v_u_7:FireServer(v_u_19)
end)
v_u_13["[X]"].MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_13, (ref) v_u_21
    v_u_13.Visible = false
    if v_u_21 then
        v_u_21.Visible = true
    end
end)
v_u_14:GetPropertyChangedSignal("Visible"):Connect(function(_)
    -- upvalues: (copy) v_u_13, (copy) v_u_14
    v_u_13.Shadow.Visible = not v_u_14.Visible
end)
