local v_u_1 = game:GetService("TweenService")
local v_u_2 = game:GetService("RunService")
local v_u_3 = require(script.Parent.Parent.Features.Themes)
local v_u_4 = require(script.Parent.Parent.Utility)
return function(p_u_5)
    -- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_4, (copy) v_u_2
    local v_u_6 = Instance.new("Frame")
    v_u_6.Name = "Dropdown"
    v_u_6.AutomaticSize = Enum.AutomaticSize.X
    v_u_6.BackgroundTransparency = 1
    v_u_6.BorderSizePixel = 0
    v_u_6.AnchorPoint = Vector2.new(0.5, 0)
    v_u_6.Position = UDim2.new(0.5, 0, 1, 10)
    v_u_6.ZIndex = -2
    v_u_6.ClipsDescendants = true
    v_u_6.Parent = p_u_5.widget
    local v_u_7 = game:GetService("GuiService")
    p_u_5:setBehaviour("Dropdown", "BackgroundTransparency", function(p8)
        -- upvalues: (copy) v_u_7
        local v9 = p8 * v_u_7.PreferredTransparency
        if p8 == 1 then
            return p8
        else
            return v9
        end
    end)
    p_u_5.janitor:add(v_u_7:GetPropertyChangedSignal("PreferredTransparency"):Connect(function()
        -- upvalues: (copy) p_u_5, (copy) v_u_6
        p_u_5:refreshAppearance(v_u_6, "BackgroundTransparency")
    end))
    local v10 = Instance.new("UICorner")
    v10.Name = "DropdownCorner"
    v10.CornerRadius = UDim.new(0, 8)
    v10.Parent = v_u_6
    local v_u_11 = Instance.new("ScrollingFrame")
    v_u_11.Name = "DropdownScroller"
    v_u_11.AutomaticSize = Enum.AutomaticSize.X
    v_u_11.BackgroundTransparency = 1
    v_u_11.BorderSizePixel = 0
    v_u_11.AnchorPoint = Vector2.new(0, 0)
    v_u_11.Position = UDim2.new(0, 0, 0, 0)
    v_u_11.ZIndex = -1
    v_u_11.ClipsDescendants = true
    v_u_11.Visible = true
    v_u_11.VerticalScrollBarInset = Enum.ScrollBarInset.None
    v_u_11.VerticalScrollBarPosition = Enum.VerticalScrollBarPosition.Right
    v_u_11.Active = false
    v_u_11.ScrollingEnabled = true
    v_u_11.AutomaticCanvasSize = Enum.AutomaticSize.Y
    v_u_11.ScrollBarThickness = 5
    v_u_11.ScrollBarImageColor3 = Color3.fromRGB(255, 255, 255)
    v_u_11.ScrollBarImageTransparency = 0.8
    v_u_11.CanvasSize = UDim2.new(0, 0, 0, 0)
    v_u_11.Selectable = false
    v_u_11.Active = true
    v_u_11.Parent = v_u_6
    local v_u_12 = Instance.new("NumberValue")
    v_u_12.Name = "DropdownSpeed"
    v_u_12.Value = 0.07
    v_u_12.Parent = v_u_6
    local v_u_13 = Instance.new("UIPadding")
    v_u_13.Name = "DropdownPadding"
    v_u_13.PaddingTop = UDim.new(0, 0)
    v_u_13.PaddingBottom = UDim.new(0, 0)
    v_u_13.Parent = v_u_11
    local v_u_14 = Instance.new("UIListLayout")
    v_u_14.Name = "DropdownList"
    v_u_14.FillDirection = Enum.FillDirection.Vertical
    v_u_14.SortOrder = Enum.SortOrder.LayoutOrder
    v_u_14.HorizontalAlignment = Enum.HorizontalAlignment.Center
    v_u_14.HorizontalFlex = Enum.UIFlexAlignment.SpaceEvenly
    v_u_14.Parent = v_u_11
    local v15 = p_u_5.dropdownJanitor
    local v_u_16 = require(p_u_5.iconModule)
    p_u_5.dropdownChildAdded:Connect(function(p_u_17)
        -- upvalues: (ref) v_u_3
        local v18 = {
            { "Widget", "BorderSize", 0 },
            { "IconCorners", "CornerRadius", UDim.new(0, 8) },
            { "Widget", "MinimumWidth", 192 },
            { "Widget", "MinimumHeight", 56 },
            { "IconLabel", "TextSize", 20 },
            { "IconOverlay", "Size", UDim2.new(1, 0, 1, 0) },
            { "PaddingLeft", "Size", UDim2.fromOffset(15, 0) },
            { "PaddingCenter", "Size", UDim2.fromOffset(12, 0) },
            { "Notice", "Position", UDim2.new(1, -24, 0, 5) },
            { "ContentsList", "HorizontalAlignment", Enum.HorizontalAlignment.Left },
            { "Selection", "Size", UDim2.new(1, -0, 1, -0) },
            { "Selection", "Position", UDim2.new(0, 0, 0, 0) }
        }
        local v19 = v_u_3.getThemeValue(p_u_17:getStateGroup("Deselected"), "IconImageScale", "Value")
        if v19 == nil or v19 == 0.5 then
            table.insert(v18, { "IconImageScale", "Value", 0.45 })
        end
        local _, v_u_20 = p_u_17:modifyTheme(v18)
        task.defer(function()
            -- upvalues: (copy) p_u_17, (copy) v_u_20
            p_u_17.joinJanitor:add(function()
                -- upvalues: (ref) p_u_17, (ref) v_u_20
                p_u_17:removeModification(v_u_20)
            end)
        end)
    end)
    p_u_5.dropdownSet:Connect(function(p21)
        -- upvalues: (copy) p_u_5, (copy) v_u_16
        for _, v22 in pairs(p_u_5.dropdownIcons) do
            v_u_16.getIconByUID(v22):destroy()
        end
        if type(p21) == "table" then
            for _, v23 in pairs(p21) do
                v23:joinDropdown(p_u_5)
            end
        end
    end)
    local function v_u_38() -- name: updateMaxIcons
        -- upvalues: (copy) v_u_6, (copy) v_u_11, (copy) v_u_14, (copy) v_u_13
        local v24 = v_u_6:GetAttribute("MaxIcons")
        if not v24 then
            return 0
        end
        local v25 = {}
        for _, v26 in pairs(v_u_11:GetChildren()) do
            if not (v26:IsA("GuiObject") and v26.Visible) then
                continue
            end
            table.insert(v25, v26)
        end
        table.sort(v25, function(p27, p28)
            return p27.AbsolutePosition.Y < p28.AbsolutePosition.Y
        end)
        local v29 = math.ceil(v24)
        local v30 = 0
        local v31 = 0
        for v32 = 1, v29 do
            local v33 = v25[v32]
            if not v33 then
                break
            end
            local v34 = v33.AbsoluteSize.Y
            local v35
            if v32 == v29 then
                v35 = v29 ~= v24
            else
                v35 = false
            end
            if v35 then
                v34 = v34 * (v24 - v29 + 1)
            end
            v30 = v30 + v34
            v31 = v31 + 1
        end
        local v36 = v_u_14.Padding.Offset
        local v37 = v31 - 1
        return v30 + v36 * math.max(v37, 0) + (v_u_13.PaddingTop.Offset + v_u_13.PaddingBottom.Offset)
    end
    local v_u_39 = nil
    local v_u_40 = nil
    local v_u_41 = nil
    local v_u_42 = nil
    local function v46() -- name: updateVisibility
        -- upvalues: (ref) v_u_3, (copy) v_u_6, (ref) v_u_41, (ref) v_u_42, (copy) v_u_12, (ref) v_u_39, (ref) v_u_40, (copy) p_u_5, (copy) v_u_38, (ref) v_u_1, (ref) v_u_4
        local v43 = v_u_3.getInstanceValue(v_u_6, "MaxIcons") or 1
        local v44
        if v_u_41 and (v_u_41 == v43 and v_u_42) then
            v44 = v_u_42
        else
            v44 = TweenInfo.new(v_u_12.Value * v43, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
            v_u_42 = v44
            v_u_41 = v43
        end
        if v_u_39 then
            v_u_39:Cancel()
            v_u_39 = nil
        end
        if v_u_40 then
            v_u_40:Cancel()
            v_u_40 = nil
        end
        if p_u_5.isSelected then
            local v45 = v_u_38()
            v_u_6.Visible = true
            v_u_6.BackgroundTransparency = 0
            v_u_6.Size = UDim2.new(0, v_u_6.Size.X.Offset, 0, 0)
            v_u_39 = v_u_1:Create(v_u_6, v_u_4.getTweenInfo(v44), {
                ["Size"] = UDim2.new(0, v_u_6.Size.X.Offset, 0, v45)
            })
            v_u_39:Play()
            v_u_39.Completed:Connect(function()
                -- upvalues: (ref) v_u_39
                v_u_39 = nil
            end)
        else
            v_u_40 = v_u_1:Create(v_u_6, TweenInfo.new(0), {
                ["Size"] = UDim2.new(0, v_u_6.Size.X.Offset, 0, 0)
            })
            v_u_40:Play()
            v_u_40.Completed:Connect(function()
                -- upvalues: (ref) v_u_40
                v_u_40 = nil
            end)
        end
    end
    v15:add(p_u_5.toggled:Connect(v46))
    v46()
    local function v_u_50() -- name: updateChildSize
        -- upvalues: (ref) v_u_3, (copy) v_u_6, (ref) v_u_41, (ref) v_u_42, (copy) v_u_12, (copy) p_u_5, (ref) v_u_39, (ref) v_u_40, (ref) v_u_2, (copy) v_u_38, (ref) v_u_1, (ref) v_u_4
        local v47 = v_u_3.getInstanceValue(v_u_6, "MaxIcons") or 1
        local v48
        if v_u_41 and (v_u_41 == v47 and v_u_42) then
            v48 = v_u_42
        else
            v48 = TweenInfo.new(v_u_12.Value * v47, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
            v_u_42 = v48
            v_u_41 = v47
        end
        if p_u_5.isSelected then
            if v_u_39 then
                v_u_39:Cancel()
                v_u_39 = nil
            end
            if v_u_40 then
                v_u_40:Cancel()
                v_u_40 = nil
            end
            v_u_2.Heartbeat:Wait()
            local v49 = v_u_38()
            v_u_39 = v_u_1:Create(v_u_6, v_u_4.getTweenInfo(v48), {
                ["Size"] = UDim2.new(0, v_u_6.Size.X.Offset, 0, v49)
            })
            v_u_39:Play()
            v_u_39.Completed:Connect(function()
                -- upvalues: (ref) v_u_39
                v_u_39 = nil
            end)
        end
    end
    v15:add(p_u_5.toggled:Connect(v46))
    local v_u_51 = 0
    local v_u_52 = false
    local function v_u_74() -- name: updateMaxIconsListener
        -- upvalues: (ref) v_u_51, (ref) v_u_52, (copy) v_u_74, (copy) v_u_6, (copy) v_u_11, (copy) v_u_16, (copy) p_u_5, (copy) v_u_14, (copy) v_u_13
        v_u_51 = v_u_51 + 1
        if v_u_52 then
            return
        end
        local v_u_53 = v_u_51
        v_u_52 = true
        task.defer(function()
            -- upvalues: (ref) v_u_52, (ref) v_u_51, (copy) v_u_53, (ref) v_u_74
            v_u_52 = false
            if v_u_51 ~= v_u_53 then
                v_u_74()
            end
        end)
        local v54 = v_u_6:GetAttribute("MaxIcons")
        if not v54 then
            return
        end
        local v55 = {}
        for _, v56 in pairs(v_u_11:GetChildren()) do
            if not (v56:IsA("GuiObject") and v56.Visible) then
                continue
            end
            local v57 = { v56, v56.AbsolutePosition.Y }
            table.insert(v55, v57)
        end
        table.sort(v55, function(p58, p59)
            return p58[2] < p59[2]
        end)
        local v60 = math.ceil(v54)
        local v61 = 0
        local v62 = 0
        local v63 = false
        for v64 = 1, v60 do
            local v65 = v55[v64]
            if not v65 then
                break
            end
            local v66 = v65[1]
            local v67 = v66.AbsoluteSize.Y
            local v68
            if v64 == v60 then
                v68 = v60 ~= v54
            else
                v68 = false
            end
            if v68 then
                v67 = v67 * (v54 - v60 + 1)
            end
            v61 = v61 + v67
            v62 = v62 + 1
            if v68 then
                continue
            end
            local v69 = v66:GetAttribute("WidgetUID")
            if v69 then
                v69 = v_u_16.getIconByUID(v69)
            end
            if not v69 then
                continue
            end
            local v70
            if v63 then
                v70 = nil
            else
                v70 = p_u_5:getInstance("ClickRegion")
                v63 = true
            end
            v69:getInstance("ClickRegion").NextSelectionUp = v70
        end
        local v71 = v_u_14.Padding.Offset
        local v72 = v62 - 1
        local v73 = v61 + v71 * math.max(v72, 0) + (v_u_13.PaddingTop.Offset + v_u_13.PaddingBottom.Offset)
        v_u_11.Size = UDim2.fromOffset(0, v73)
    end
    v15:add(v_u_11:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(v_u_74))
    v15:add(v_u_11.ChildAdded:Connect(v_u_74))
    v15:add(v_u_11.ChildRemoved:Connect(v_u_50))
    v15:add(v_u_11.ChildRemoved:Connect(v_u_74))
    v15:add(v_u_6:GetAttributeChangedSignal("MaxIcons"):Connect(v_u_74))
    v15:add(v_u_6:GetAttributeChangedSignal("MaxIcons"):Connect(v_u_50))
    v15:add(p_u_5.childThemeModified:Connect(v_u_74))
    v_u_74()
    for _, v75 in pairs(v_u_11:GetChildren()) do
        if not v75:IsA("GuiObject") then
            continue
        end
        v75:GetPropertyChangedSignal("Visible"):Connect(v_u_50)
        v75:GetPropertyChangedSignal("Size"):Connect(v_u_50)
    end
    v_u_11.ChildAdded:Connect(function(p76)
        -- upvalues: (ref) v_u_2, (copy) v_u_50
        v_u_2.Heartbeat:Wait()
        if p76:IsA("GuiObject") then
            p76:GetPropertyChangedSignal("Visible"):Connect(v_u_50)
            p76:GetPropertyChangedSignal("Size"):Connect(v_u_50)
        end
        v_u_50()
    end)
    v_u_6.Visible = false
    return v_u_6
end
