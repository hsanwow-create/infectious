local v_u_1 = game.Players.LocalPlayer
local v_u_2 = v_u_1:WaitForChild("Marketplace")
repeat
    wait()
until v_u_1:WaitForChild("DataLoaded").Value == true
local _ = game.ReplicatedStorage.RemoteEvent.InventoryEvent
local v_u_3 = script.Parent
local v_u_4 = v_u_3.Parent
local v_u_5 = v_u_3:WaitForChild("ButtonBar")
local v_u_6 = v_u_3:WaitForChild("MainFrame")
v_u_6.Visible = true
local v_u_7 = v_u_3:WaitForChild("TitleLabel"):WaitForChild("Back")
local v8 = v_u_6:WaitForChild("ScrollFramePrimary")
local v_u_9 = v_u_3:WaitForChild("ConfirmFrame")
local v_u_10 = v_u_3:WaitForChild("SecondFrame")
v_u_10.Visible = false
local v_u_11 = v_u_3:WaitForChild("ThirdFrame")
v_u_11.Visible = false
local v_u_12 = v_u_3:WaitForChild("FourthFrame")
v_u_12.Visible = false
local v13 = v_u_3:WaitForChild("FifthFrame")
v13.Visible = false
local v_u_14 = {
    v8,
    v_u_10,
    v_u_11,
    v_u_12,
    v13
}
local v_u_15 = require(game.ReplicatedStorage.Modules.Maid)
local v_u_16 = require(game.ReplicatedStorage.Modules.Marketplace)
local v_u_17 = require(v_u_4:WaitForChild("ShopUtil"))
local v_u_18 = require(game.ReplicatedStorage.Modules.Utilities)
local v_u_19 = v_u_6.Size
local v_u_20 = v_u_6.Position
function changeLayout(p21, p22) -- name: changeLayout
    if p21:FindFirstChildWhichIsA("UIListLayout") then
        p21:FindFirstChildWhichIsA("UIListLayout"):Destroy()
    end
    if p21:FindFirstChildWhichIsA("UIGridLayout") then
        p21:FindFirstChildWhichIsA("UIGridLayout"):Destroy()
    end
    script:WaitForChild(p22):Clone().Parent = p21
end
function selectTopButton(p23) -- name: selectTopButton
    -- upvalues: (copy) v_u_5
    for _, v24 in pairs(v_u_5:GetChildren()) do
        if not (v24:IsA("ImageButton") and v24:FindFirstChild("Filter")) then
            continue
        end
        v24.Filter.Visible = false
    end
    p23.Filter.Visible = true
end
function recurseMarketplace(p25, p_u_26, p_u_27, p28, p_u_29) -- name: recurseMarketplace
    -- upvalues: (copy) v_u_18, (copy) v_u_2, (copy) v_u_16, (copy) v_u_15, (copy) v_u_14, (copy) v_u_17, (copy) v_u_4, (copy) v_u_9
    v_u_18:setupAdjustibleScrollingFrame(p_u_27, 24)
    for v_u_30, v_u_31 in pairs(p25) do
        if typeof(v_u_31) ~= "table" then
            continue
        end
        if typeof(v_u_30) == "string" then
            local v32 = p28
            local v33 = {}
            local v34 = nil
            for v35, v36 in pairs(p_u_29) do
                v33[v35] = v36
            end
            if v33.Primary and not v33.Secondary then
                v33.Secondary = v_u_30
            elseif v33.Secondary and not v33.Tertiary then
                v33.Tertiary = v_u_30
            elseif v33.Tertiary and not v33.Quaternary then
                v33.Quaternary = v_u_30
            elseif v33.Quaternary and not v33.Quinary then
                v33.Quinary = v_u_30
            end
            local v37 = v_u_2
            if p_u_29.Primary and v37:FindFirstChild(p_u_29.Primary) then
                v37 = v37[p_u_29.Primary]
                if p_u_29.Secondary and v37:FindFirstChild(p_u_29.Secondary) then
                    v37 = v37[p_u_29.Secondary]
                    if p_u_29.Tertiary and v37:FindFirstChild(p_u_29.Tertiary) then
                        v37 = v37[p_u_29.Tertiary]
                        if p_u_29.Quaternary and v37:FindFirstChild(p_u_29.Quaternary) then
                            v37 = v37[p_u_29.Quaternary]
                        end
                    end
                end
            end
            local v38 = v32 + 1
            local v_u_39 = script:WaitForChild("BannerButton"):Clone()
            v_u_39.Name = v_u_30
            v_u_39.MouseButton1Click:Connect(function()
                -- upvalues: (copy) v_u_39
                openNext(v_u_39)
            end)
            v_u_39.Parent = p_u_27
            if v_u_31.Texture then
                v_u_39.Image = v_u_31.Texture
            end
            if v_u_16.Metadata[v_u_30] then
                v_u_39.Image = v_u_16.Metadata[v_u_30][1]
                v_u_39.LayoutOrder = v_u_16.Metadata[v_u_30].LayoutOrder or 0
            end
            if p_u_26 == "Skins" then
                if v_u_2["Main Weapon"]:FindFirstChild(v_u_30) and v_u_2["Main Weapon"][v_u_30].Value == false then
                    v_u_39.Visible = false
                    local v_u_40 = nil
                    v_u_40 = v_u_2["Main Weapon"][v_u_30].Changed:Connect(function()
                        -- upvalues: (ref) v_u_40, (copy) v_u_39
                        v_u_40:Disconnect()
                        v_u_40 = nil
                        v_u_39.Visible = true
                    end)
                end
            elseif p_u_26 == "Effects" then
                local v_u_41 = v_u_2.Effects:FindFirstChild(v_u_30)
                local function v_u_44(p42) -- name: hasAnEffect
                    for _, v43 in p42:GetChildren() do
                        if not v43:IsA("BoolValue") or (v43.Name == "Default" or v43.Value ~= true) then
                            continue
                        end
                        return true
                    end
                end
                if v_u_2["Main Weapon"]:FindFirstChild(v_u_30) and v_u_2["Main Weapon"][v_u_30].Value == false then
                    v_u_39.Visible = false
                    local v_u_45 = nil
                    v_u_45 = v_u_2["Main Weapon"][v_u_30].Changed:Connect(function()
                        -- upvalues: (ref) v_u_45, (copy) v_u_44, (copy) v_u_41, (copy) v_u_39, (ref) v_u_15
                        v_u_45:Disconnect()
                        v_u_45 = nil
                        if v_u_44(v_u_41) then
                            v_u_39.Visible = true
                        else
                            local v_u_46 = v_u_15.new()
                            for _, v47 in v_u_41:GetChildren() do
                                if not v47:IsA("BoolValue") then
                                    continue
                                end
                                v_u_46:GiveTask(v47.Changed:Connect(function()
                                    -- upvalues: (ref) v_u_39, (copy) v_u_46
                                    v_u_39.Visible = true
                                    v_u_46:DoCleaning()
                                end))
                            end
                        end
                    end)
                end
            elseif p_u_26 == "Animations" then
                if v_u_30 == "Emotes" then
                    v_u_39.LayoutOrder = 3
                elseif v_u_30 == "Human Animations" then
                    v_u_39.LayoutOrder = 2
                elseif v_u_30 == "Smiler Animations" then
                    v_u_39.LayoutOrder = 1
                end
            end
            local v_u_48 = script:WaitForChild("CategoryFrame"):Clone()
            v_u_48.Name = v_u_30
            v_u_48.Parent = v_u_14[v38]
            v_u_48:SetAttribute("PrimaryFrame", p_u_26)
            recurseMarketplace(v_u_31, v_u_30, v_u_48, v38, v33)
            local v_u_49 = v37:FindFirstChild(v_u_30)
            if not (v_u_49:FindFirstChild("Equipped") and v_u_48) then
                break
            end
            if v_u_48:FindFirstChild(v_u_49.Equipped.Value) and (v_u_48:FindFirstChild(v_u_49.Equipped.Value):IsA("ImageButton") and v_u_48:FindFirstChild(v_u_49.Equipped.Value):FindFirstChild("NameLabel")) then
                local v50, v51, _ = Color3.toHSV(v_u_48:FindFirstChild(v_u_49.Equipped.Value, true).NameLabel.TextColor3)
                v_u_48:FindFirstChild(v_u_49.Equipped.Value).NameLabel.TextColor3 = Color3.fromHSV(v50, v51, 0.5)
            end
            if v34 then
                break
            end
            v_u_49.Equipped.Changed:Connect(function()
                -- upvalues: (copy) v_u_48, (copy) v_u_49
                if v_u_48:FindFirstChild(v_u_49.Equipped.Value) and (v_u_48[v_u_49.Equipped.Value]:IsA("ImageButton") and v_u_48[v_u_49.Equipped.Value]:FindFirstChild("NameLabel")) then
                    for _, v52 in pairs(v_u_48:GetChildren()) do
                        if not (v52:IsA("ImageButton") and v52:FindFirstChild("NameLabel")) then
                            continue
                        end
                        v52.NameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                    end
                    local v53, v54, _ = Color3.toHSV(v_u_48[v_u_49.Equipped.Value].NameLabel.TextColor3)
                    v_u_48[v_u_49.Equipped.Value].NameLabel.TextColor3 = Color3.fromHSV(v53, v54, 0.5)
                end
            end)
        else
            if typeof(v_u_30) ~= "number" then
                continue
            end
            local v55 = false
            local v_u_56 = v_u_2
            if p_u_29.Primary and v_u_56:FindFirstChild(p_u_29.Primary) then
                v55 = v_u_56[p_u_29.Primary]:FindFirstChild(v_u_31.Name) and (v_u_56[p_u_29.Primary][v_u_31.Name]:IsA("BoolValue") and v_u_56[p_u_29.Primary][v_u_31.Name].Value == true) and true or v55
                v_u_56 = v_u_56[p_u_29.Primary]
                if p_u_29.Secondary and v_u_56:FindFirstChild(p_u_29.Secondary) then
                    v55 = v_u_56[p_u_29.Secondary]:FindFirstChild(v_u_31.Name) and (v_u_56[p_u_29.Secondary][v_u_31.Name]:IsA("BoolValue") and v_u_56[p_u_29.Secondary][v_u_31.Name].Value == true) and true or v55
                    v_u_56 = v_u_56[p_u_29.Secondary]
                    if p_u_29.Tertiary and v_u_56:FindFirstChild(p_u_29.Tertiary) then
                        v55 = v_u_56[p_u_29.Tertiary]:FindFirstChild(v_u_31.Name) and (v_u_56[p_u_29.Tertiary][v_u_31.Name]:IsA("BoolValue") and v_u_56[p_u_29.Tertiary][v_u_31.Name].Value == true) and true or v55
                        v_u_56 = v_u_56[p_u_29.Tertiary]
                        if p_u_29.Quaternary and v_u_56:FindFirstChild(p_u_29.Quaternary) then
                            v55 = v_u_56[p_u_29.Quaternary]:FindFirstChild(v_u_31.Name) and (v_u_56[p_u_29.Quaternary][v_u_31.Name]:IsA("BoolValue") and v_u_56[p_u_29.Quaternary][v_u_31.Name].Value == true) and true or v55
                            v_u_56 = v_u_56[p_u_29.Quaternary]
                        end
                    end
                end
            end
            local function v_u_63() -- name: createButton
                -- upvalues: (copy) p_u_27, (ref) v_u_18, (copy) p_u_26, (ref) v_u_17, (ref) v_u_4, (copy) v_u_31, (ref) v_u_16, (copy) v_u_30, (copy) p_u_29, (ref) v_u_9
                local v57 = script:WaitForChild("SquareButton"):Clone()
                changeLayout(p_u_27, "UIGridLayout")
                v_u_18:setupAdjustibleScrollingFrame(p_u_27, 24)
                if p_u_26:match("Weapon") then
                    p_u_27.UIGridLayout.CellSize = UDim2.fromScale(0.45, 0.5)
                    p_u_27.Size = UDim2.fromScale(0.5, 1)
                end
                if not p_u_27:FindFirstChild("Open Shop") and p_u_27:GetAttribute("PrimaryFrame") ~= "Effects" then
                    local v58 = script:WaitForChild("SquareButton"):Clone()
                    v58.NameLabel.Text = "Shop"
                    v58.Image = "rbxassetid://6201868120"
                    v58.SmileCoinsLabel.Visible = false
                    v58.Name = "Open Shop"
                    v58.LayoutOrder = 99
                    v58.MouseButton1Click:Connect(function()
                        -- upvalues: (ref) v_u_17, (ref) v_u_4
                        v_u_17:SwitchHybrid(v_u_4.Shop)
                    end)
                    local v59 = Instance.new("StringValue")
                    v59.Name = "IgnoreAutoNaming"
                    v59.Parent = v58
                    v58.Parent = p_u_27
                end
                v57.Name = v_u_31.Name
                if v_u_16.Metadata[v_u_30] then
                    v57.Image = v_u_16.Metadata[v_u_30][1]
                end
                if v57:FindFirstChild("SmileCoinsLabel") and v_u_31.SmileCoins then
                    v57.SmileCoinsLabel.Visible = true
                    v57.SmileCoinsLabel.Text = v_u_31.SmileCoins .. "S"
                end
                if not v_u_31.HideRarityTag and v_u_31.Rarity ~= nil then
                    v57.SmileCoinsLabel.Visible = true
                    v57.SmileCoinsLabel.Text = v_u_31.Rarity
                    v57.SmileCoinsLabel.TextColor3 = v_u_16.Metadata[v_u_31.Rarity].Color
                    v57.SmileCoinsLabel.TextStrokeTransparency = 0.5
                end
                v57.Image = v_u_31.Texture or ""
                v57.ImageColor3 = v_u_31.ImageColor3 and v_u_18:TableToRGB(v_u_31.ImageColor3) or Color3.new(1, 1, 1)
                v57.NameLabel.Text = v_u_31.Name
                v57.LayoutOrder = v_u_31.Rarity and v_u_16.Metadata[v_u_31.Rarity].LayoutOrder or 0
                v57.Parent = p_u_27
                v_u_17:viewportShopButton(p_u_26, v_u_31, nil, v57)
                local v_u_60 = {}
                for v61, v62 in pairs(p_u_29) do
                    v_u_60[v61] = v62
                end
                v_u_60.Item = v_u_31.Name
                v57.MouseButton1Click:Connect(function()
                    -- upvalues: (ref) v_u_9, (copy) v_u_60, (ref) v_u_31, (ref) p_u_27
                    v_u_9.Visible = true
                    v_u_60.Mode = "Equip"
                    v_u_9.Update:Fire(v_u_60, v_u_31, p_u_27)
                end)
            end
            if v_u_56 and v_u_56:FindFirstChild(v_u_31.Name) then
                v_u_56[v_u_31.Name].Changed:Connect(function()
                    -- upvalues: (ref) v_u_56, (copy) v_u_31, (copy) v_u_63, (copy) p_u_27
                    if v_u_56[v_u_31.Name].Value == true then
                        v_u_63()
                    elseif v_u_56[v_u_31.Name].Value == false and p_u_27:FindFirstChild(v_u_31.Name) then
                        p_u_27[v_u_31.Name]:Destroy()
                    end
                end)
            end
            if not v55 then
                continue
            end
            v_u_63()
        end
    end
end
function openNext(p64) -- name: openNext
    -- upvalues: (copy) v_u_14, (copy) v_u_19, (copy) v_u_20, (copy) v_u_17, (copy) v_u_1, (copy) v_u_3, (copy) v_u_10, (copy) v_u_11, (copy) v_u_6, (copy) v_u_12, (copy) v_u_7, (copy) v_u_5, (copy) v_u_16
    local v65 = p64.Parent
    for v66, v67 in v_u_14 do
        if v66 == 1 then
            continue
        end
        v67.Size = v_u_19
        v67.Position = v_u_20
    end
    if p64.Name == "Main Weapon" then
        v_u_17:displayMainWeaponFrame(v_u_1, v_u_3)
    else
        if p64.Name == "Skins" or (p64.Parent.Name == "Skins" or (p64.Name == "Effects" or p64.Parent.Name == "Effects")) then
            v_u_10.Size = UDim2.new(0.3, -20, 0.75, 0)
            v_u_10.Position = UDim2.new(0.15, 0, 1, -5)
            v_u_11.Size = UDim2.new(0.7, -20, 0.75, 0)
            v_u_11.Position = UDim2.new(0.65, 0, 1, -5)
            v_u_11.Visible = true
            if p64.Name == "Skins" or p64.Name == "Effects" then
                local v68 = p64.Name
                for _, v69 in v_u_11:GetChildren() do
                    if v69:GetAttribute("PrimaryFrame") ~= v68 or v69.Name ~= "Bat" then
                        continue
                    end
                    openNext(v69)
                end
            end
            v_u_6.Visible = false
            v_u_10.Visible = true
            v_u_12.Visible = false
            if p64.Name == "Skins" or p64.Name == "Effects" then
                for _, v70 in pairs(v_u_10:GetChildren()) do
                    if not v70:IsA("ScrollingFrame") then
                        continue
                    end
                    v70.Visible = false
                end
                if v_u_10:FindFirstChild(p64.Name) then
                    v_u_10[p64.Name].Visible = true
                end
                local v71 = false
                for _, v72 in v_u_10:GetChildren() do
                    if v72:GetAttribute("PrimaryFrame") ~= v65.Name or v72.Name ~= p64.Name then
                        continue
                    end
                    v72.Visible = true
                    v71 = true
                end
                if not v71 and v_u_10:FindFirstChild(p64.Name) then
                    v_u_10[p64.Name].Visible = true
                end
                v_u_7.Visible = true
            else
                for _, v73 in pairs(v_u_11:GetChildren()) do
                    if not v73:IsA("ScrollingFrame") then
                        continue
                    end
                    v73.Visible = false
                end
                if v_u_11:FindFirstChild(p64.Name) then
                    v_u_11[p64.Name].Visible = true
                end
                local v74 = false
                for _, v75 in v_u_10:GetChildren() do
                    if v75:GetAttribute("PrimaryFrame") ~= v65.Name or v75.Name ~= p64.Name then
                        continue
                    end
                    v75.Visible = true
                    v74 = true
                end
                if not v74 and v_u_10:FindFirstChild(p64.Name) then
                    v_u_10[p64.Name].Visible = true
                end
                v_u_7.Visible = true
            end
        end
        if p64:GetAttribute("PrimaryFrame") == "Skins" or p64:GetAttribute("PrimaryFrame") == "Effects" then
            v_u_10.Size = UDim2.new(0.3, -20, 0.75, 0)
            v_u_10.Position = UDim2.new(0.15, 0, 1, -5)
            v_u_11.Size = UDim2.new(0.7, -20, 0.75, 0)
            v_u_11.Position = UDim2.new(0.65, 0, 1, -5)
            v_u_11.Visible = true
            for _, v76 in pairs(v_u_11:GetChildren()) do
                if not v76:IsA("ScrollingFrame") then
                    continue
                end
                v76.Visible = false
            end
            for _, v77 in v_u_11:GetChildren() do
                if v77.Name ~= "Bat" or v77:GetAttribute("PrimaryFrame") ~= p64:GetAttribute("PrimaryFrame") then
                    continue
                end
                v77.Visible = true
            end
        end
    end
    if p64:IsDescendantOf(v_u_5) and v_u_10:FindFirstChild(p64.Name) then
        selectTopButton(p64)
        v_u_6.Visible = false
        v_u_10.Visible = true
        v_u_11.Visible = p64.Name == "Skins" and true or p64.Name == "Effects"
        v_u_12.Visible = false
        for _, v78 in pairs(v_u_10:GetChildren()) do
            if not v78:IsA("ScrollingFrame") then
                continue
            end
            v78.Visible = false
        end
        local v79 = false
        for _, v80 in v_u_10:GetChildren() do
            if v80:GetAttribute("PrimaryFrame") ~= v65.Name or v80.Name ~= p64.Name then
                continue
            end
            v80.Visible = true
            v79 = true
        end
        if not v79 then
            v_u_10[p64.Name].Visible = true
        end
        v_u_7.Visible = true
        return
    elseif p64:IsDescendantOf(v_u_6) and v_u_10:FindFirstChild(p64.Name) then
        v_u_6.Visible = false
        v_u_10.Visible = true
        local v81 = v_u_11
        local v82 = not v_u_16.ShopLayout[p64.Name]
        if v82 then
            if p64.Name == "Skins" then
                v82 = false
            else
                v82 = p64.Name ~= "Effects"
            end
        end
        v81.Visible = v82
        v_u_12.Visible = false
        for _, v83 in pairs(v_u_10:GetChildren()) do
            if not v83:IsA("ScrollingFrame") then
                continue
            end
            v83.Visible = false
        end
        v_u_10[p64.Name].Visible = true
        local v84 = false
        for _, v85 in v_u_10:GetChildren() do
            if v85:GetAttribute("PrimaryFrame") ~= v65.Name or v85.Name ~= p64.Name then
                continue
            end
            v85.Visible = true
            v84 = true
        end
        if not v84 then
            v_u_10[p64.Name].Visible = true
        end
        v_u_7.Visible = true
        return
    elseif p64:IsDescendantOf(v_u_10) and v_u_11:FindFirstChild(p64.Name) then
        v_u_6.Visible = false
        v_u_10.Visible = p64.Parent.Name == "Skins" and true or p64.Parent.Name == "Effects"
        v_u_11.Visible = true
        v_u_12.Visible = false
        for _, v86 in pairs(v_u_11:GetChildren()) do
            if not v86:IsA("ScrollingFrame") then
                continue
            end
            v86.Visible = false
        end
        local v87 = false
        for _, v88 in v_u_11:GetChildren() do
            if v88:GetAttribute("PrimaryFrame") ~= v65.Name or v88.Name ~= p64.Name then
                continue
            end
            v88.Visible = true
            v87 = true
        end
        if not v87 then
            v_u_11[p64.Name].Visible = true
        end
        v_u_7.Visible = true
    elseif p64:IsDescendantOf(v_u_11) and v_u_12:FindFirstChild(p64.Name) then
        v_u_6.Visible = false
        v_u_11.Visible = false
        v_u_12.Visible = true
        for _, v89 in pairs(v_u_12:GetChildren()) do
            if not v89:IsA("ScrollingFrame") then
                continue
            end
            v89.Visible = false
        end
        local v90 = false
        for _, v91 in v_u_12:GetChildren() do
            if v91:GetAttribute("PrimaryFrame") ~= v65.Name or v91.Name ~= p64.Name then
                continue
            end
            v91.Visible = true
            v90 = true
        end
        if not v90 then
            v_u_12[p64.Name].Visible = true
        end
        v_u_7.Visible = true
    end
end
function goBack() -- name: goBack
    -- upvalues: (copy) v_u_14, (copy) v_u_19, (copy) v_u_20, (copy) v_u_9, (copy) v_u_10, (copy) v_u_6, (copy) v_u_7, (copy) v_u_11, (copy) v_u_12
    for v92, v93 in v_u_14 do
        if v92 == 1 then
            continue
        end
        v93.Size = v_u_19
        v93.Position = v_u_20
    end
    v_u_9.Visible = false
    if v_u_10.Visible == true then
        v_u_10.Visible = false
        v_u_6.Visible = true
        v_u_7.Visible = false
        return
    elseif v_u_11.Visible == true then
        v_u_11.Visible = false
        v_u_10.Visible = true
    elseif v_u_12.Visible == true then
        v_u_12.Visible = false
        v_u_11.Visible = true
    end
end
v_u_7.MouseButton1Click:Connect(goBack)
for v94, v95 in pairs(v_u_16.Inventory) do
    if typeof(v95) ~= "table" then
        continue
    end
    local v96 = 1
    local v_u_97 = script:WaitForChild("BannerButton"):Clone()
    v_u_97.Name = v94
    v_u_97.NameLabel.Text = v94
    v_u_97.BorderSizePixel = 0
    v_u_97.Parent = v_u_5
    v_u_97.MouseButton1Click:Connect(function()
        -- upvalues: (copy) v_u_9, (copy) v_u_97
        v_u_9.Visible = false
        openNext(v_u_97)
    end)
    if v_u_16.Metadata[v94] then
        v_u_97.Image = v_u_16.Metadata[v94][1]
    end
    local v_u_98 = script:WaitForChild("BannerButton"):Clone()
    v_u_98.Name = v94
    v_u_98.MouseButton1Click:Connect(function()
        -- upvalues: (copy) v_u_9, (copy) v_u_98
        v_u_9.Visible = false
        openNext(v_u_98)
    end)
    v_u_98.Parent = v_u_14[v96]
    if v_u_16.Metadata[v94] then
        v_u_98.Image = v_u_16.Metadata[v94][1]
    end
    local v99 = v96 + 1
    local v_u_100 = script:WaitForChild("CategoryFrame"):Clone()
    v_u_100.Name = v94
    v_u_100.Parent = v_u_14[v99]
    v_u_100.ChildAdded:Connect(function()
        -- upvalues: (copy) v_u_100
        if #v_u_100:GetChildren() > 6 then
            v_u_100.CanvasSize = UDim2.fromScale(0, 4)
            for _, v101 in pairs(v_u_100:GetChildren()) do
                if not v101:IsA("ImageButton") then
                    continue
                end
                v101.Size = UDim2.fromScale(1, 0.1)
            end
        end
    end)
    recurseMarketplace(v95, v94, v_u_100, v99, {
        ["Primary"] = v94
    })
end
for _, v102 in pairs(v_u_3:GetChildren()) do
    if not (v102:IsA("Frame") and v102.Name:match("Frame")) then
        continue
    end
    for _, v103 in pairs(v102:GetChildren()) do
        if not v103:IsA("ScrollingFrame") then
            continue
        end
        for _, v104 in pairs(v103:GetChildren()) do
            if not v104:IsA("ImageButton") or (not v104:FindFirstChild("NameLabel") or v104:FindFirstChild("IgnoreAutoNaming")) then
                continue
            end
            v104.NameLabel.Text = v104.Name
        end
    end
end
