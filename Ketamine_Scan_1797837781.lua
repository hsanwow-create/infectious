local v_u_1 = {}
local v_u_2 = game.Players.LocalPlayer
local v3 = script.Parent
local v_u_4 = v3:WaitForChild("Shop"):WaitForChild("MainFrame"):WaitForChild("ScrollFramePrimary")
local v_u_5 = require(game.ReplicatedStorage.Modules.Marketplace)
local v_u_6 = require(game.ReplicatedStorage.Modules.Marketplace.BundleInfo)
local v_u_7 = require(game.ReplicatedStorage.Modules.UIGraphics)
local v_u_8 = require(v3:WaitForChild("ShopUtil"))
local v_u_9 = require(game.ReplicatedStorage.Modules.Utilities)
require(v3:WaitForChild("Exceptions"))
local v_u_10 = require(game.ReplicatedStorage.Modules.GameInfo)
require(game.ReplicatedStorage.Modules.GameAnalyticsClient)
require(game.ReplicatedStorage.Modules.DailyShopUtil)
local v_u_11 = require(script:WaitForChild("Passes"))
function v_u_1.setupPass(_, p12, p_u_13) -- name: setupPass
    -- upvalues: (copy) v_u_2
    p12.MouseEnter:Connect(function() end)
    p12.MouseLeave:Connect(function() end)
    p12:FindFirstChild("Description")
    p12.MouseButton1Click:Connect(function()
        -- upvalues: (ref) v_u_2, (copy) p_u_13
        if not v_u_2.Stats[p_u_13].Value then
            game.MarketplaceService:PromptGamePassPurchase(v_u_2, p_u_13)
        end
    end)
end
function v_u_1.setupProduct(_, p_u_14, p_u_15) -- name: setupProduct
    -- upvalues: (copy) v_u_9, (copy) v_u_2
    local v_u_16 = p_u_14:FindFirstChild("Description")
    p_u_14.MouseEnter:Connect(function()
        -- upvalues: (copy) p_u_14, (copy) v_u_16
        game.TweenService:Create(p_u_14.TextLabel, TweenInfo.new(0.5), {
            ["AnchorPoint"] = Vector2.new(0, 1)
        }):Play()
        if v_u_16 then
            game.TweenService:Create(v_u_16, TweenInfo.new(0.5), {
                ["AnchorPoint"] = Vector2.new(0, 0)
            }):Play()
        end
    end)
    p_u_14.MouseLeave:Connect(function()
        -- upvalues: (copy) p_u_14, (copy) v_u_16
        game.TweenService:Create(p_u_14.TextLabel, TweenInfo.new(0.5), {
            ["AnchorPoint"] = Vector2.new(0, 0)
        }):Play()
        if v_u_16 then
            game.TweenService:Create(v_u_16, TweenInfo.new(0.5), {
                ["AnchorPoint"] = Vector2.new(1, 0)
            }):Play()
        end
    end)
    p_u_14.MouseButton1Click:Connect(function()
        -- upvalues: (ref) v_u_9, (copy) p_u_14, (ref) v_u_2, (copy) p_u_15
        if v_u_9:getServerType() == "VIPServer" then
            game.ReplicatedStorage.Bindable.MessageEvent:Fire("You cannot buy in VIP Servers!")
        elseif not p_u_14.BoughtCover.Visible then
            game.MarketplaceService:PromptProductPurchase(v_u_2, p_u_15)
        end
    end)
end
function v_u_1.init(_, p17) -- name: init
    -- upvalues: (copy) v_u_11, (copy) v_u_4, (copy) v_u_2, (copy) v_u_10, (copy) v_u_6, (copy) v_u_5, (copy) v_u_8, (copy) v_u_7, (copy) v_u_1
    p17.Changed.Event:Connect(function(p18, p19)
        -- upvalues: (ref) v_u_11, (ref) v_u_4
        v_u_11:setProductData(p18, p19)
        if p18 == "StarterPack" and p19 == true then
            v_u_4:WaitForChild("StarterPack").BoughtCover.Visible = true
            return
        elseif p18 == "SeasonalBundle1" and p19 == true then
            v_u_4:WaitForChild("Bundle").BoughtCover.Visible = true
            return
        elseif p18 == "PeachRingBundle1" and p19 == true then
            v_u_4:WaitForChild("PeachRingBundle").BoughtCover.Visible = true
            return
        elseif p18 == "GiftStarterPack" and p19 == true then
            v_u_4:WaitForChild("StarterPack").BoughtCover.Visible = true
            return
        elseif p18 == "GiftSeasonalBundle1" and p19 == true then
            v_u_4:WaitForChild("Bundle").BoughtCover.Visible = true
            return
        elseif p18 == "GiftPeachRingBundle1" and p19 == true then
            v_u_4:WaitForChild("PeachRingBundle").BoughtCover.Visible = true
            return
        elseif p18 == "GiftVIP" and p19 == true then
            v_u_4:WaitForChild("VIP").BoughtCover.Visible = true
            return
        elseif p18 == "GiftCustomChat" and p19 == true then
            v_u_4:WaitForChild("CustomChat").BoughtCover.Visible = true
        elseif p18 == "GiftChooseNextMap" and p19 == true then
            v_u_4:WaitForChild("ChooseNextMap").BoughtCover.Visible = true
        end
    end)
    v_u_11:setProductData("KeyPassPremium", p17.Data.KeyPassPremium)
    v_u_11:setProductData("FestivePassPremium", p17.Data.FestivePassPremium)
    v_u_4:WaitForChild("StarterPack").BoughtCover.Visible = p17.Data.StarterPack or p17.Data.GiftStarterPack
    v_u_4:WaitForChild("Bundle").BoughtCover.Visible = p17.Data.SeasonalBundle1 or p17.Data.GiftSeasonalBundle1
    v_u_4:WaitForChild("PeachRingBundle").BoughtCover.Visible = p17.Data.PeachRingBundle1 or p17.Data.GiftPeachRingBundle1
    v_u_4:WaitForChild("VIP").BoughtCover.Visible = v_u_2.Stats[v_u_10.GamePassIDs.newVipID].Value or v_u_2.Stats[v_u_10.GamePassIDs.vipID].Value
    v_u_4:WaitForChild("CustomChat").BoughtCover.Visible = v_u_2.Stats[v_u_10.GamePassIDs.nameTagID].Value
    v_u_4:WaitForChild("ChooseNextMap").BoughtCover.Visible = v_u_2.Stats[v_u_10.GamePassIDs.chooseNextMap].Value
    for _, v20 in {
        {
            ["sku"] = "GiftStarterPack",
            ["display_name"] = "Starter Pack",
            ["button_name"] = "StarterPack"
        },
        {
            ["sku"] = "GiftVIP",
            ["display_name"] = "VIP",
            ["button_name"] = "VIP"
        },
        {
            ["sku"] = "GiftCustomChat",
            ["display_name"] = "Custom Chat",
            ["button_name"] = "CustomChat"
        },
        {
            ["sku"] = "GiftChooseNextMap",
            ["display_name"] = "Choose Next Map",
            ["button_name"] = "ChooseNextMap"
        },
        {
            ["sku"] = "GiftSeasonalBundle1",
            ["display_name"] = "Bundle",
            ["button_name"] = "Bundle"
        },
        {
            ["sku"] = "GiftPeachRingBundle1",
            ["display_name"] = "Peach Ring Bundle",
            ["button_name"] = "PeachRingBundle"
        }
    } do
        local v_u_21 = v20.sku
        local v_u_22 = v20.display_name
        v_u_4:WaitForChild(v20.button_name).GiftButton.MouseButton1Click:Connect(function()
            -- upvalues: (ref) v_u_2, (ref) v_u_10, (copy) v_u_21, (copy) v_u_22
            v_u_2.PlayerScripts.GuiRequests.Request:Fire("RobuxGiftGui", {
                ["ID"] = v_u_10.ProductIds[v_u_21],
                ["Name"] = v_u_22,
                ["sku"] = v_u_21
            })
        end)
    end
    v_u_11:init(v_u_4:WaitForChild("CratePass_KeyCrate"), "KeyCrate")
    v_u_11:init(v_u_4:WaitForChild("CratePass_RedKeyCrate"), "RedKeyCrate")
    v_u_11:init(v_u_4:WaitForChild("CratePass_GreenKeyCrate"), "GreenKeyCrate")
    v_u_11:init(v_u_4:WaitForChild("CratePass_FestivePass"), "FestivePass", true)
    task.spawn(function()
        -- upvalues: (ref) v_u_2, (ref) v_u_4
        if not game["Run Service"]:IsStudio() then
            local v23 = game.PolicyService.GetPolicyInfoForPlayerAsync
            local v24 = game.PolicyService
            local v25 = v_u_2
            local v26, v27 = pcall(v23, v24, v25)
            v_u_4:WaitForChild("EmptyPass").Visible = not v26 or v27.ArePaidRandomItemsRestricted
        end
    end)
    task.spawn(function()
        -- upvalues: (ref) v_u_10, (ref) v_u_4
        repeat
            task.wait()
        until v_u_10.GamePassInfoLoaded and v_u_10.ProductInfoLoaded
        for v28, v29 in v_u_10:GetGamepassInfo() do
            local v30 = v29.PriceInRobux or "Off Sale"
            local v31 = tostring(v30)
            if v28 == v_u_10.GamePassIDs.newVipID then
                v_u_4.VIP.RobuxFrame.NameLabel.Text = v31
            elseif v28 == v_u_10.GamePassIDs.nameTagID then
                v_u_4.CustomChat.RobuxFrame.NameLabel.Text = v31
            elseif v28 == v_u_10.GamePassIDs.chooseNextMap then
                v_u_4.ChooseNextMap.RobuxFrame.NameLabel.Text = v31
            elseif v28 == v_u_10.GamePassIDs.doubleEmotesID then
                v_u_4.DoubleEmotes.RobuxFrame.NameLabel.Text = v31
            else
                if v28 ~= v_u_10.GamePassIDs.teamAvatar then
                    continue
                end
                v_u_4.TeamAvatar.RobuxFrame.NameLabel.Text = v31
            end
        end
        for v32, v33 in v_u_10:getProductInfo() do
            if v32 == v_u_10.ProductIds.StarterPack then
                v_u_4.StarterPack.RobuxFrame.NameLabel.Text = v33.PriceInRobux
            elseif v32 == v_u_10.ProductIds.SeasonalBundle1 then
                v_u_4.Bundle.RobuxFrame.NameLabel.Text = v33.PriceInRobux
            else
                if v32 ~= v_u_10.ProductIds.PeachRingBundle1 then
                    continue
                end
                v_u_4.PeachRingBundle.RobuxFrame.NameLabel.Text = v33.PriceInRobux
            end
        end
    end)
    local v_u_34 = v_u_4:WaitForChild("PeachRingBundle")
    local v35 = {}
    for v36, v37 in v_u_6.Bundles["Peach Ring Bundle"] do
        local v38 = require(game.ReplicatedStorage.Modules.CloneTable)(v_u_5:getCrateItemFromSKU(v37))
        if v36 == 1 then
            v_u_34.ItemContainer.CanvasGroup.ImageLabel.Image = v38.Node.Texture
        end
        table.insert(v35, v38)
    end
    local v_u_39 = v35[1]
    local function v41() -- name: getHintText
        -- upvalues: (ref) v_u_39
        local v40 = ("[%*] "):format(v_u_39.ItemName) .. v_u_39.Node.Name
        if v_u_39.SKU:match("effect") then
            v40 = v40 .. " Effect"
        end
        if v_u_39.SKU:match("emote") then
            v40 = ("[Emote] %*"):format(v_u_39.Node.Name)
        end
        return v40
    end
    local v_u_42 = v_u_39
    for _, v_u_43 in v35 do
        local v44 = v_u_34.Items.UIPadding.IconButton:Clone()
        v44.Visible = true
        v44.Image = v_u_43.Node.Texture or ""
        if v_u_43.Node.Rarity then
            v44.UIStroke.Color = v_u_5.Metadata[v_u_43.Node.Rarity].Color or Color3.new(1, 1, 1)
        end
        v44.Parent = v_u_34.Items
        if v_u_43.Category == "Emotes" then
            v_u_8:viewportShopButton(v_u_43.Category, v_u_43.Node, nil, v44, true).Parent = v44
        end
        local v_u_45 = v_u_7:setupButtonHint(v44, v41)
        v44.MouseEnter:Connect(function()
            -- upvalues: (ref) v_u_42, (copy) v_u_43, (copy) v_u_45, (ref) v_u_8
            v_u_42 = v_u_43
            local v46 = v_u_45
            local v47 = ("[%*] "):format(v_u_42.ItemName) .. v_u_42.Node.Name
            if v_u_42.SKU:match("effect") then
                v47 = v47 .. " Effect"
            end
            if v_u_42.SKU:match("emote") then
                v47 = ("[Emote] %*"):format(v_u_42.Node.Name)
            end
            v46.Text = v47
            if v_u_43.Category == "Emotes" then
                v_u_8:playEmoteSound(v_u_43.Node)
            end
        end)
        v44.MouseLeave:Connect(function()
            -- upvalues: (ref) v_u_8
            v_u_8:stopEmoteSound()
        end)
    end
    v_u_34.MouseEnter:Connect(function()
        -- upvalues: (copy) v_u_34
        v_u_34.Items.Visible = true
    end)
    v_u_34.MouseLeave:Connect(function()
        -- upvalues: (copy) v_u_34
        v_u_34.Items.Visible = false
    end)
    local v_u_48 = v_u_34.Items
    local v_u_49 = v_u_48:WaitForChild("UIGridLayout")
    local function v71() -- name: updateGrid
        -- upvalues: (copy) v_u_48, (copy) v_u_49
        local v50 = 0
        for _, v51 in v_u_48:GetChildren() do
            if not (v51:IsA("GuiObject") and v51.Visible) then
                continue
            end
            v50 = v50 + 1
        end
        if v50 ~= 0 then
            local v52 = v_u_48.AbsoluteSize.X
            local v53 = v_u_48.AbsoluteSize.Y
            local v54 = v_u_48:FindFirstChildOfClass("UIPadding")
            if v54 then
                local v55 = v54.PaddingLeft
                local v56 = v52 - (v55.Offset + v55.Scale * v52)
                local v57 = v54.PaddingRight
                local v58 = v_u_48.AbsoluteSize.X
                v52 = v56 - (v57.Offset + v57.Scale * v58)
                local v59 = v54.PaddingTop
                local v60 = v53 - (v59.Offset + v59.Scale * v53)
                local v61 = v54.PaddingBottom
                local v62 = v_u_48.AbsoluteSize.Y
                v53 = v60 - (v61.Offset + v61.Scale * v62)
            end
            local v63 = 0
            for v64 = 1, math.min(10, v50) do
                local v65 = v50 / v64
                local v66 = math.ceil(v65)
                local v67 = (v52 - (v64 - 1) * 4) / v64
                local v68 = (v53 - (v66 - 1) * 4) / v66
                local v69 = math.min(v67, v68)
                local v70 = math.floor(v69)
                v63 = math.max(v63, v70)
            end
            v_u_49.CellSize = UDim2.fromOffset(v63, v63)
            v_u_49.CellPadding = UDim2.fromOffset(4, 4)
        end
    end
    v_u_48.ChildAdded:Connect(v71)
    v_u_48.ChildRemoved:Connect(v71)
    v_u_48:GetPropertyChangedSignal("AbsoluteSize"):Connect(v71)
    v71();
    (function() -- name: updateOnDataLoaded
        -- upvalues: (ref) v_u_4, (ref) v_u_2
        v_u_4:WaitForChild("StarterPack").Visible = true
        if v_u_2.Marketplace["Main Weapon"].Katana.Value == true then
            v_u_4:WaitForChild("StarterPack").Visible = false
        end
        v_u_2.Marketplace["Main Weapon"].Katana.Changed:Connect(function(p72)
            -- upvalues: (ref) v_u_4
            if p72 then
                v_u_4:WaitForChild("StarterPack").Visible = false
            end
        end)
    end)()
    v_u_1:setupProduct(v_u_4:WaitForChild("StarterPack"), v_u_10.ProductIds.StarterPack)
    v_u_1:setupProduct(v_u_4:WaitForChild("Bundle"), v_u_10.ProductIds.SeasonalBundle1)
    v_u_1:setupProduct(v_u_4:WaitForChild("PeachRingBundle"), v_u_10.ProductIds.PeachRingBundle1)
    v_u_1:setupPass(v_u_4:WaitForChild("VIP"), v_u_10.GamePassIDs.newVipID)
    v_u_1:setupPass(v_u_4:WaitForChild("CustomChat"), v_u_10.GamePassIDs.nameTagID)
    v_u_1:setupPass(v_u_4:WaitForChild("ChooseNextMap"), v_u_10.GamePassIDs.chooseNextMap)
    v_u_1:setupPass(v_u_4:WaitForChild("ChooseNextMap"), v_u_10.GamePassIDs.chooseNextMap)
    v_u_1:setupPass(v_u_4:WaitForChild("DoubleEmotes"), v_u_10.GamePassIDs.doubleEmotesID)
    v_u_1:setupPass(v_u_4:WaitForChild("TeamAvatar"), v_u_10.GamePassIDs.teamAvatar)
end
return v_u_1
