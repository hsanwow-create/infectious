local v1 = {}
local v_u_2 = require(game.ReplicatedStorage.Modules.Marketplace)
require(game.ReplicatedStorage.Modules.Marketplace.CrateUtil)
local v_u_3 = require(game.ReplicatedStorage.Modules.CloneTable)
local v_u_4 = require(game.ReplicatedStorage.Modules.UIGraphics)
local v_u_5 = require(script.Parent.Parent.Parent.Parent.Hybrid.ShopUtil)
local v_u_6 = script.Parent
local v_u_7 = v_u_6.Parent
local _ = v_u_7.Parent.Parent
local v_u_8 = v_u_6:WaitForChild("ContainerFrame"):WaitForChild("ActualContainerFrame")
local v_u_9 = script:WaitForChild("SpinnerCard")
local v_u_10 = v_u_7:WaitForChild("UnboxNotice")
local v_u_11 = v_u_7:WaitForChild("ConfirmPurchase")
function shuffleArray(p12) -- name: shuffleArray
    local v13 = {}
    for v14 = 1, #p12 do
        v13[v14] = p12[v14]
    end
    local v15 = math.random
    for v16 = #v13, 2, -1 do
        local v17 = v15(1, v16)
        local v18 = v13[v17]
        local v19 = v13[v16]
        v13[v16] = v18
        v13[v17] = v19
    end
    return v13
end
function v1.Spin(_, p20, p21, p22, _, p23) -- name: Spin
    -- upvalues: (copy) v_u_7, (copy) v_u_9, (copy) v_u_8, (copy) v_u_2, (copy) v_u_5, (copy) v_u_6, (copy) v_u_3, (copy) v_u_10, (copy) v_u_11, (copy) v_u_4
    local function v27(p24, p25) -- name: createSpinnerCard
        -- upvalues: (ref) v_u_9, (ref) v_u_8, (ref) v_u_2, (ref) v_u_5
        local v26 = v_u_9:Clone()
        v26.Parent = v_u_8
        v26.RarityText.Text = p24
        v26.WeaponName.Text = p25.Name
        v26.Overlay.Image = p25.Overlay or ""
        v26.Image = p25.Texture or ""
        v26.RarityText.TextColor3 = v_u_2.Metadata[p24].Color
        if p25.ImageColor3 then
            v26.ImageColor3 = Color3.new(p25.ImageColor3[1], p25.ImageColor3[2], p25.ImageColor3[3])
        end
        if p25.Category == "Emotes" then
            v_u_5:viewportShopButton(p25.Category, p25, nil, v26, false, false).Parent = v26
        end
        return v26
    end
    v_u_6.ContainerFrame.Size = UDim2.fromOffset(v_u_6.BG.AbsoluteSize.X / 2, v_u_6.BG.AbsoluteSize.Y - 25)
    v_u_6.Visible = true
    v_u_7.BG.Visible = false
    v_u_7.Shadow.Visible = false
    v_u_7.TitleLabel.Visible = false
    v_u_7.ButtonBar.Visible = false
    v_u_7.MainFrame.Visible = false
    v_u_7.SecondFrame.Visible = false
    v_u_7.ThirdFrame.Visible = false
    v_u_7.Parent.SwitcherFrame.Visible = false
    local v28 = v_u_6.Size
    v_u_6.Size = UDim2.new(0, v28.X.Offset, v28.Y.Scale, v28.Y.Offset)
    game.TweenService:Create(v_u_6, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ["Size"] = v28
    }):Play()
    local v29 = p20.Node.Name
    local v30 = p20.Node.Rarity
    local v_u_31 = p20.Node.Texture
    local v32 = {}
    local v33 = {
        "Common",
        "Rare",
        "Ultra",
        "Legendary"
    }
    local v34 = p21.Contents
    local v35 = {}
    if p22.Secondary == "Seasonal" then
        for v36 in v34 do
            local v37 = v_u_3(v_u_2:getCrateItemFromSKU(v36))
            if not v37 then
                continue
            end
            if v37.Category == "Emotes" then
                v37.Node.Category = "Emotes"
            end
            local v38 = v37.Node
            table.insert(v35, v38)
        end
    else
        for _, v39 in v_u_2:getInventoryItemData(p22) do
            if not v34[v39.Name] then
                continue
            end
            table.insert(v35, v39)
        end
    end
    for _, v40 in v33 do
        local v41 = {}
        for _, v42 in v35 do
            if v42.Rarity ~= v40 or v42.ExcludeFromSpin then
                continue
            end
            table.insert(v41, v42)
        end
        for _ = 1, p21.Rarities[v40] do
            local v43 = v27(v40, v41[math.random(1, #v41)])
            table.insert(v32, v43)
        end
    end
    local v44 = v_u_9:Clone()
    v44.Parent = v_u_8
    v44.RarityText.Text = v30
    v44.WeaponName.Text = v29
    v44.Image = v_u_31 or ""
    v44.Overlay.Image = p20.Node.Overlay or ""
    if p20.Node.ImageColor3 then
        v44.ImageColor3 = Color3.new(p20.Node.ImageColor3[1], p20.Node.ImageColor3[2], p20.Node.ImageColor3[3])
    end
    v44.RarityText.TextColor3 = v_u_2.Metadata[v30].Color
    if p20.Category == "Emotes" then
        v_u_5:viewportShopButton(p20.Category, p20.Node, nil, v44, false, false).Parent = v44
    end
    local v45 = shuffleArray(v32)
    local v_u_46 = v44.AbsoluteSize.X
    local v47 = { -90 * (v_u_46 + 5) + v_u_46 - v44.AbsoluteSize.X * 0.02, -90 * (v_u_46 + 5) + v_u_46 - v44.AbsoluteSize.X * 0.98 }
    local v_u_48 = v47[math.random(#v47)]
    for v49, v50 in pairs(v45) do
        v50.Position = UDim2.new(0, v49 * (v_u_46 + 5) - v_u_46, 0.5, 0)
        v50.Visible = true
        v50.Name = "CARD_" .. v49
    end
    local v_u_51 = nil
    v_u_51 = v_u_6.SkipButton.MouseButton1Click:Connect(function()
        -- upvalues: (ref) v_u_51, (ref) v_u_6, (ref) v_u_8, (copy) v_u_48
        if v_u_51 then
            v_u_51:Disconnect()
            v_u_51 = nil
        end
        v_u_6.SkipButton.Visible = false
        game.TweenService:Create(v_u_8, TweenInfo.new(0.5, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
            ["Position"] = UDim2.new(0.5, v_u_48, 0.5, 0)
        }):Play()
    end)
    local v52 = v_u_51
    local v53 = {
        ["Common"] = {
            ["Rare"] = true,
            ["Ultra"] = true,
            ["Legendary"] = true
        },
        ["Rare"] = {
            ["Ultra"] = true,
            ["Legendary"] = true
        },
        ["Ultra"] = {
            ["Common"] = true,
            ["Rare"] = true
        },
        ["Legendary"] = {
            ["Common"] = true,
            ["Rare"] = true
        }
    }
    local v54 = {}
    for _, v55 in v35 do
        if not v53[v30][v55.Rarity] then
            continue
        end
        table.insert(v54, v55)
    end
    for _, v56 in { 89, 91 } do
        if #v54 <= 0 then
            continue
        end
        local v57 = math.random(#v54)
        local v58 = v54[v57]
        table.remove(v54, v57)
        v27(v58.Rarity, v58).Position = UDim2.new(0, v56 * (v_u_46 + 5) - v_u_46, 0.5, 0)
    end
    v44.Position = UDim2.new(0, (#v32 - 10) * (v_u_46 + 5) - v_u_46, 0.5, 0)
    v44.ZIndex = 2
    v44.Name = "WinnerCard"
    v_u_8.Position = UDim2.new(0.5, 0, 0.5, 0)
    local v_u_59 = 0
    local v_u_60 = v_u_8.Position.X.Offset
    local v62 = v_u_8:GetPropertyChangedSignal("Position"):Connect(function()
        -- upvalues: (ref) v_u_59, (ref) v_u_8, (ref) v_u_60, (copy) v_u_46
        local v61 = v_u_8.Position.X.Offset - v_u_60
        v_u_59 = math.abs(v61)
        if v_u_46 < v_u_59 then
            v_u_59 = 0
            v_u_60 = v_u_8.Position.X.Offset
            game.SoundService:PlayLocalSound(script.Tick)
        end
    end)
    tick()
    local _ = tick() + v_u_2.Metadata.SpinData.TotalSpeed
    local v63 = game.TweenService:Create(v_u_8, TweenInfo.new(v_u_2.Metadata.SpinData.TotalSpeed, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {
        ["Position"] = UDim2.new(0.5, v_u_48, 0.5, 0)
    })
    v63:Play()
    v63.Completed:Wait()
    if v52 then
        v52:Disconnect()
        v_u_51 = nil
        v_u_6.SkipButton.Visible = false
    end
    task.wait(1)
    if v62 then
        v62:Disconnect()
    end
    local v64 = nil
    for _, v65 in pairs(v_u_8:GetChildren()) do
        if not v65:IsA("ImageLabel") or (v65.Position.X.Scale <= 0.94 or v65.Position.X.Scale >= 0.98) then
            continue
        end
        v64 = v65
    end
    v_u_10.RewardCategory.Value = p21.SpinType or "Skins"
    v_u_10.WeaponName.Value = v29
    v_u_10.WeaponRarity.Value = v30
    v_u_10.WeaponTextColor.Value = v64 and v64.WeaponName.TextColor3 or Color3.new(1, 1, 1)
    v_u_10.ImageLabel.Image = v_u_31 or ""
    if p20.Node.ImageColor3 then
        v_u_10.ImageLabel.ImageColor3 = Color3.new(p20.Node.ImageColor3[1], p20.Node.ImageColor3[2], p20.Node.ImageColor3[3])
    else
        v_u_10.ImageLabel.ImageColor3 = Color3.new(1, 1, 1)
    end
    v_u_10.ImageLabel.Overlay.Image = p20.Node.Overlay or ""
    local v66 = v_u_2.Metadata.SpinData[v30 .. "DulicatedRefund"] or v_u_2.Metadata.SpinData.DulicatedRefund
    local v67 = v_u_10.ImageLabel.WeaponName
    local v68
    if p23 then
        local v69 = v66 * 100
        v68 = " (Duplicate) " .. tostring(v69) .. "% Refund" or ""
    else
        v68 = ""
    end
    v67.Text = v29 .. v68
    v_u_10.ImageLabel.WeaponRarity.Text = v30
    v_u_10.ImageLabel.WeaponRarity.TextColor3 = v_u_2.Metadata[v30].Color
    v_u_10.FlashFrame.BackgroundTransparency = 0
    v_u_10.FlashFrame.Size = UDim2.new(10, 0, 0, 0)
    v_u_10.UIAspectRatioConstraint.AspectRatio = 10
    game.TweenService:Create(v_u_10.UIAspectRatioConstraint, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ["AspectRatio"] = 1
    }):Play()
    game.TweenService:Create(v_u_10.FlashFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        ["BackgroundTransparency"] = 1,
        ["Size"] = nil,
        ["Size"] = UDim2.new(10, 0, 3, 0)
    }):Play()
    v_u_10.Visible = true
    local v_u_70
    if p20.Category == "Emotes" then
        v_u_70 = v_u_5:viewportShopButton(p20.Category, p20.Node, nil, v_u_10.ImageLabel, true)
        v_u_70.Parent = v_u_10.ImageLabel
        v_u_5:playEmoteSound(p20.Node)
    else
        v_u_70 = nil
    end
    v_u_10.ClaimButton.MouseButton1Click:Once(function()
        -- upvalues: (ref) v_u_10, (ref) v_u_11, (ref) v_u_70, (ref) v_u_5, (ref) v_u_4, (copy) v_u_31, (ref) v_u_7
        v_u_10.Visible = false
        v_u_11.Visible = true
        v_u_11.CrateFrame.Visible = true
        if v_u_70 then
            v_u_70:Destroy()
            v_u_70 = nil
        end
        v_u_5:stopEmoteSound()
        local v71 = game.Players.LocalPlayer.PlayerGui.MenuGui.ButtonFrame.ButtonList.Inventory
        v_u_4:tweenImageToInventory(v_u_31, v_u_10.AbsolutePosition + Vector2.new(v_u_10.AbsoluteSize.X / 2, v_u_10.AbsoluteSize.Y / 2), v71.AbsolutePosition + Vector2.new(v71.AbsoluteSize.X / 2, v71.AbsoluteSize.Y / 2))
        v_u_7.BG.Visible = true
        v_u_7.Shadow.Visible = true
        v_u_7.TitleLabel.Visible = true
        v_u_7.ButtonBar.Visible = true
        v_u_7.MainFrame.Visible = true
        v_u_7.SecondFrame.Visible = true
        v_u_7.ThirdFrame.Visible = true
        v_u_7.Parent.SwitcherFrame.Visible = true
        v_u_7.MainFrame.Visible = false
    end)
    script.Reward:Play()
    v_u_4:createGuiEffect({
        ["parent"] = nil,
        ["imageId"] = "rbxassetid://7178707203",
        ["size"] = nil,
        ["position"] = nil,
        ["lifetime"] = 1,
        ["acceleration"] = nil,
        ["velocity"] = nil,
        ["newSize"] = nil,
        ["transparency"] = 0.5,
        ["newTransparency"] = 1,
        ["newColor"] = nil,
        ["parent"] = v_u_10,
        ["size"] = UDim2.fromOffset(0, 0),
        ["position"] = UDim2.fromScale(0.5, 0.5),
        ["acceleration"] = Vector2.new(0, 0),
        ["velocity"] = Vector2.new(0, 0),
        ["newSize"] = UDim2.fromOffset(400, 400),
        ["newColor"] = Color3.fromRGB(255, 255, 255)
    })
    for _ = 1, 5 do
        v_u_4:createGuiEffect({
            ["parent"] = nil,
            ["imageId"] = "rbxassetid://324363432",
            ["size"] = nil,
            ["position"] = nil,
            ["lifetime"] = 3,
            ["acceleration"] = nil,
            ["velocity"] = nil,
            ["newSize"] = nil,
            ["transparency"] = 0,
            ["newTransparency"] = 1,
            ["color"] = nil,
            ["newColor"] = nil,
            ["parent"] = v_u_10,
            ["size"] = UDim2.fromOffset(0, 0),
            ["position"] = UDim2.fromScale(0.5, 0.5),
            ["acceleration"] = Vector2.new(0, 0),
            ["velocity"] = Vector2.new(math.random(-50, 50), math.random(-50, 50)),
            ["newSize"] = UDim2.fromOffset(300, 300),
            ["color"] = v_u_2.Metadata[v30].Color,
            ["newColor"] = Color3.new(1, 1, 1)
        })
    end
    v_u_6.Visible = false
    for _, v72 in pairs(v_u_8:GetChildren()) do
        v72:Destroy()
    end
end
return v1
