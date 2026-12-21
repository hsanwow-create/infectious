local v_u_1 = false
local v_u_2 = 0
return function(p_u_3)
    -- upvalues: (ref) v_u_1, (ref) v_u_2
    local v_u_4 = game:GetService("GuiService")
    local v_u_5 = game:GetService("Players")
    local v_u_6 = game:GetService("UserInputService")
    local v7 = {}
    local v_u_8 = require(script.Parent.Parent.Packages.GoodSignal).new()
    local v_u_9 = v_u_4:GetGuiInset()
    local v_u_10 = 0
    local v_u_11 = 0
    local v_u_12 = 0
    local v_u_13 = 0
    local v_u_14 = false
    local v_u_15 = false
    local function v_u_22() -- name: checkInset
        -- upvalues: (copy) v_u_4, (ref) v_u_14, (ref) v_u_15, (copy) v_u_6, (copy) p_u_3, (ref) v_u_13, (copy) v_u_5, (copy) v_u_22, (ref) v_u_1, (ref) v_u_9, (ref) v_u_10, (ref) v_u_11, (ref) v_u_12, (copy) v_u_8, (ref) v_u_2
        local v16 = v_u_4.TopbarInset.Height
        local v17 = v16 <= 36
        v_u_14 = v_u_4:IsTenFootInterface()
        v_u_15 = v_u_6.VREnabled
        p_u_3.isOldTopbar = v17
        v_u_13 = v_u_13 + 1
        if v_u_13 == 1 then
            task.delay(5, function()
                -- upvalues: (ref) v_u_5, (ref) v_u_13, (ref) v_u_22
                v_u_5.LocalPlayer:WaitForChild("PlayerGui")
                if v_u_13 == 1 then
                    v_u_22()
                end
            end)
        end
        if p_u_3.isOldTopbar and (v16 ~= 0 and (not v_u_14 and (not v_u_15 and v_u_1 == false))) then
            v_u_1 = true
            task.defer(function()
                -- upvalues: (ref) p_u_3, (ref) v_u_4
                local v18 = script.Parent.Parent.Features.Themes
                local v19 = require(v18.Classic)
                p_u_3.modifyBaseTheme(v19)
                local function v20() -- name: decideToHideTopbar
                    -- upvalues: (ref) v_u_4, (ref) p_u_3
                    if v_u_4.MenuIsOpen then
                        p_u_3.setTopbarEnabled(false, true)
                    else
                        p_u_3.setTopbarEnabled()
                    end
                end
                v_u_4:GetPropertyChangedSignal("MenuIsOpen"):Connect(v20)
                if v_u_4.MenuIsOpen then
                    p_u_3.setTopbarEnabled(false, true)
                else
                    p_u_3.setTopbarEnabled()
                end
            end)
        end
        v_u_9 = v_u_4:GetGuiInset()
        v_u_10 = v17 and 12 or v_u_9.Y - 50
        v_u_11 = v17 and 2 or 0
        v_u_12 = -2
        if v_u_4.TopbarInset.Height == 0 and not v_u_1 then
            v_u_11 = v_u_11 + 13
            v_u_12 = 50
        end
        v_u_8:Fire(v_u_9)
        local v_u_21 = v_u_9.Y
        if v_u_21 ~= v_u_2 then
            v_u_2 = v_u_21
            task.defer(function()
                -- upvalues: (ref) p_u_3, (copy) v_u_21
                p_u_3.insetHeightChanged:Fire(v_u_21)
            end)
        end
    end
    v_u_4:GetPropertyChangedSignal("TopbarInset"):Connect(v_u_22)
    v_u_22()
    local v_u_23 = Instance.new("ScreenGui")
    v_u_8:Connect(function()
        -- upvalues: (copy) v_u_23, (ref) v_u_10
        v_u_23:SetAttribute("StartInset", v_u_10)
    end)
    v_u_23.Name = "TopbarStandard"
    v_u_23.Enabled = true
    v_u_23.DisplayOrder = p_u_3.baseDisplayOrder
    v_u_23.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    v_u_23.IgnoreGuiInset = true
    v_u_23.ResetOnSpawn = false
    v_u_23.ScreenInsets = Enum.ScreenInsets.TopbarSafeInsets
    v7[v_u_23.Name] = v_u_23
    p_u_3.baseDisplayOrderChanged:Connect(function()
        -- upvalues: (copy) v_u_23, (copy) p_u_3
        v_u_23.DisplayOrder = p_u_3.baseDisplayOrder
    end)
    local v_u_24 = Instance.new("Frame")
    v_u_24.Name = "Holders"
    v_u_24.BackgroundTransparency = 1
    v_u_8:Connect(function()
        -- upvalues: (ref) v_u_14, (ref) v_u_15, (ref) v_u_12, (copy) v_u_24, (ref) v_u_11
        local v25
        if v_u_14 and v_u_15 then
            v25 = UDim2.new(1, 0, 0, 36)
        else
            v25 = UDim2.new(1, 0, 1, v_u_12)
        end
        v_u_24.Position = UDim2.new(0, 0, 0, v_u_11)
        v_u_24.Size = v25
    end)
    v_u_24.Visible = true
    v_u_24.ZIndex = 1
    v_u_24.Parent = v_u_23
    local v_u_26 = v_u_23:Clone()
    local v_u_27 = v_u_26.Holders
    local function v28() -- name: updateCenteredHoldersHeight
        -- upvalues: (copy) v_u_27, (copy) v_u_4, (ref) v_u_12
        v_u_27.Size = UDim2.new(1, 0, 0, v_u_4.TopbarInset.Height + v_u_12)
    end
    v_u_26.Name = "TopbarCentered"
    v_u_26.DisplayOrder = p_u_3.baseDisplayOrder
    v_u_26.ScreenInsets = Enum.ScreenInsets.None
    p_u_3.baseDisplayOrderChanged:Connect(function()
        -- upvalues: (copy) v_u_26, (copy) p_u_3
        v_u_26.DisplayOrder = p_u_3.baseDisplayOrder
    end)
    v7[v_u_26.Name] = v_u_26
    v_u_8:Connect(v28)
    v_u_27.Size = UDim2.new(1, 0, 0, v_u_4.TopbarInset.Height + v_u_12)
    local v_u_29 = v_u_23:Clone()
    v_u_29.Name = v_u_29.Name .. "Clipped"
    v_u_29.DisplayOrder = p_u_3.baseDisplayOrder + 1
    p_u_3.baseDisplayOrderChanged:Connect(function()
        -- upvalues: (copy) v_u_29, (copy) p_u_3
        v_u_29.DisplayOrder = p_u_3.baseDisplayOrder + 1
    end)
    v7[v_u_29.Name] = v_u_29
    local v_u_30 = v_u_26:Clone()
    v_u_30.Name = v_u_30.Name .. "Clipped"
    v_u_30.DisplayOrder = p_u_3.baseDisplayOrder + 1
    p_u_3.baseDisplayOrderChanged:Connect(function()
        -- upvalues: (copy) v_u_30, (copy) p_u_3
        v_u_30.DisplayOrder = p_u_3.baseDisplayOrder + 1
    end)
    v7[v_u_30.Name] = v_u_30
    local v_u_31 = Instance.new("ScrollingFrame")
    v_u_31:SetAttribute("IsAHolder", true)
    v_u_31.Name = "Left"
    v_u_8:Connect(function()
        -- upvalues: (copy) v_u_31, (ref) v_u_10
        v_u_31.Position = UDim2.fromOffset(v_u_10, 0)
    end)
    v_u_31.Size = UDim2.new(1, -24, 1, 0)
    v_u_31.BackgroundTransparency = 1
    v_u_31.Visible = true
    v_u_31.ZIndex = 1
    v_u_31.Active = false
    v_u_31.ClipsDescendants = true
    v_u_31.HorizontalScrollBarInset = Enum.ScrollBarInset.None
    v_u_31.CanvasSize = UDim2.new(0, 0, 1, -1)
    v_u_31.AutomaticCanvasSize = Enum.AutomaticSize.X
    v_u_31.ScrollingDirection = Enum.ScrollingDirection.X
    v_u_31.ScrollBarThickness = 0
    v_u_31.BorderSizePixel = 0
    v_u_31.Selectable = false
    v_u_31.ScrollingEnabled = false
    v_u_31.ElasticBehavior = Enum.ElasticBehavior.Never
    v_u_31.Parent = v_u_24
    local v_u_32 = Instance.new("UIListLayout")
    v_u_8:Connect(function()
        -- upvalues: (copy) v_u_32, (ref) v_u_10
        v_u_32.Padding = UDim.new(0, v_u_10)
    end)
    v_u_32.FillDirection = Enum.FillDirection.Horizontal
    v_u_32.SortOrder = Enum.SortOrder.LayoutOrder
    v_u_32.VerticalAlignment = Enum.VerticalAlignment.Bottom
    v_u_32.HorizontalAlignment = Enum.HorizontalAlignment.Left
    v_u_32.Parent = v_u_31
    local v_u_33 = v_u_31:Clone()
    v_u_8:Connect(function()
        -- upvalues: (copy) v_u_33, (ref) v_u_10
        v_u_33.UIListLayout.Padding = UDim.new(0, v_u_10)
    end)
    v_u_33.ScrollingEnabled = false
    v_u_33.UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v_u_33.Name = "Center"
    v_u_33.Parent = v_u_27
    local v_u_34 = v_u_31:Clone()
    v_u_8:Connect(function()
        -- upvalues: (copy) v_u_34, (ref) v_u_10
        v_u_34.UIListLayout.Padding = UDim.new(0, v_u_10)
    end)
    v_u_34.UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
    v_u_34.Name = "Right"
    v_u_34.AnchorPoint = Vector2.new(1, 0)
    v_u_34.Position = UDim2.new(1, -16, 0, 0)
    v_u_34.Parent = v_u_24
    local v_u_35 = game:GetService("StarterGui")
    local v_u_36 = {}
    local function v_u_46() -- name: updateRightOffset
        -- upvalues: (copy) v_u_5, (copy) p_u_3, (ref) v_u_14, (ref) v_u_15, (copy) v_u_35, (copy) v_u_34
        local v37 = false
        local v38 = v_u_5.LocalPlayer
        if v38 then
            v38 = v_u_5.LocalPlayer.Character
        end
        if v38 then
            v38 = v38:FindFirstChildWhichIsA("Humanoid")
        end
        if v38 and not (p_u_3.isOldTopbar or (v_u_14 or v_u_15)) then
            local v39 = v_u_35.GetCoreGuiEnabled
            local v40 = v_u_35
            local v41 = Enum.CoreGuiType.Health
            local v42, v43 = pcall(v39, v40, v41)
            local v44 = v38.HealthDisplayType
            if v42 and (v43 and v44 ~= Enum.HumanoidHealthDisplayType.AlwaysOff) then
                v37 = v44 == Enum.HumanoidHealthDisplayType.AlwaysOn and true or v38.Health < v38.MaxHealth
            end
        end
        local v45 = v37 and 136 or 0
        v_u_34.Position = UDim2.new(1, -16 - v45, 0, 0)
        v_u_34.Size = UDim2.new(1, -24 - v45, 1, 0)
    end
    local function v_u_60(p47) -- name: trackCharacter
        -- upvalues: (copy) v_u_36, (copy) v_u_46
        for _, v48 in pairs(v_u_36) do
            v48:Disconnect()
        end
        local v49 = v_u_36
        table.clear(v49)
        local v50 = p47:WaitForChild("Humanoid", 10)
        if v50 then
            local v51 = v_u_36
            local v52 = v50.HealthChanged
            local v53 = v_u_46
            table.insert(v51, v52:Connect(v53))
            local v54 = v_u_36
            local v55 = v50:GetPropertyChangedSignal("MaxHealth")
            local v56 = v_u_46
            table.insert(v54, v55:Connect(v56))
            local v57 = v_u_36
            local v58 = v50:GetPropertyChangedSignal("HealthDisplayType")
            local v59 = v_u_46
            table.insert(v57, v58:Connect(v59))
        end
        v_u_46()
    end
    v_u_8:Connect(v_u_46)
    task.defer(function()
        -- upvalues: (copy) v_u_5, (copy) v_u_60
        local v61 = v_u_5.LocalPlayer
        v61.CharacterAdded:Connect(v_u_60)
        if v61.Character then
            v_u_60(v61.Character)
        end
    end)
    v_u_8:Fire(v_u_9)
    return v7
end
