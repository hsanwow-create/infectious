local v1 = game:GetService("Players")
local v_u_2 = game:GetService("ContextActionService")
local v_u_3 = game:GetService("UserInputService")
local v_u_4 = game:GetService("TextChatService")
game:GetService("StarterGui")
local v_u_5 = game:GetService("GuiService")
game:GetService("RunService")
local v_u_6 = game:GetService("VRService")
local v_u_7 = v1.LocalPlayer
local v8 = v_u_7:WaitForChild("PlayerGui")
local v9 = v_u_5.PreferredTransparency or 1
local v_u_10 = 0.5 * v9
local v_u_11 = Color3.fromRGB(25, 27, 29)
local v_u_12 = Color3.fromRGB(90, 142, 233)
local v_u_13 = 0.5 * v9
local v_u_14 = Color3.fromRGB(255, 255, 255)
local v_u_15 = Color3.new(1, 1, 1)
local v_u_16 = Color3.new(0, 0, 0)
local v17 = Color3.fromRGB(25, 27, 29)
local v_u_18 = 0.2 * v9
local v19 = Color3.new(1, 1, 1)
local v_u_20 = Font.new("rbxasset://fonts/families/Arimo.json")
local v_u_21 = Enum.KeyCode.Backspace.Value
local v22 = require(game.ReplicatedStorage.Modules.Utilities)
local v23 = v_u_5:IsTenFootInterface()
local v24 = v_u_3.TouchEnabled
if v24 then
    if v22:checkTouchDeviceType() == "Mobile" then
        v24 = workspace.CurrentCamera.ViewportSize.X < 1024
    else
        v24 = false
    end
end
local v_u_25 = v_u_6.VREnabled
local v_u_26 = v23 and 24 or 10
local v_u_27 = v23 and 100 or 60
local v_u_28 = v_u_25 and 6 or (v24 and 3 or 10)
local v_u_29 = v_u_25 and 3 or (v24 and 2 or 4)
local v_u_30 = false
local v_u_31 = false
local v_u_32 = false
local v_u_33 = false
local v_u_34 = false
local v_u_35 = 0
local v_u_36 = {}
local v_u_37 = {}
local v_u_38 = nil
local v_u_39 = {}
local v_u_40 = nil
local v_u_41 = nil
local v_u_42 = v_u_7.Character or v_u_7.CharacterAdded:Wait()
local v_u_43 = v_u_42:WaitForChild("Humanoid")
local v_u_44 = v_u_7:WaitForChild("Backpack")
local v_u_45 = {}
local v_u_46 = Instance.new("ScreenGui")
v_u_46.ResetOnSpawn = false
v_u_46.IgnoreGuiInset = true
v_u_46.Name = "MobileBackpack"
v_u_46.Parent = v8
local v_u_47 = Instance.new("Frame")
v_u_47.BackgroundTransparency = 1
v_u_47.Name = "Backpack"
v_u_47.Size = UDim2.fromScale(1, 1)
v_u_47.Visible = false
v_u_47.Parent = v_u_46
local v_u_48 = Instance.new("Frame")
v_u_48.BackgroundTransparency = 1
v_u_48.Name = "Hotbar"
v_u_48.Size = UDim2.fromScale(1, 1)
v_u_48.Parent = v_u_47
local v_u_49 = Instance.new("Frame")
v_u_49.Name = "Inventory"
v_u_49.BackgroundTransparency = v_u_10
v_u_49.BackgroundColor3 = v_u_11
v_u_49.Active = true
v_u_49.Visible = false
v_u_49.Parent = v_u_47
local v_u_50 = Instance.new("TextButton")
v_u_50.Name = "VRInventorySelector"
v_u_50.BackgroundTransparency = 1
v_u_50.Text = ""
v_u_50.Size = UDim2.fromScale(1, 1)
v_u_50.Parent = v_u_49
local v51 = Instance.new("ImageLabel")
v51.BackgroundTransparency = 1
v51.Name = "Selector"
v51.Size = UDim2.fromScale(1, 1)
v51.Image = "rbxasset://textures/ui/Keyboard/key_selection_9slice.png"
v51.ScaleType = Enum.ScaleType.Slice
v51.SliceCenter = Rect.new(12, 12, 52, 52)
v51.Visible = false
v_u_50.SelectionImageObject = v51
local v_u_52 = Instance.new("ScrollingFrame")
v_u_52.BackgroundTransparency = 1
v_u_52.Name = "ScrollingFrame"
v_u_52.Size = UDim2.fromScale(1, 1)
v_u_52.Selectable = false
v_u_52.ScrollingDirection = Enum.ScrollingDirection.Y
v_u_52.BorderSizePixel = 0
v_u_52.ScrollBarThickness = 8
v_u_52.ScrollBarImageColor3 = Color3.new(1, 1, 1)
v_u_52.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
v_u_52.CanvasSize = UDim2.fromOffset(0, 0)
v_u_52.Parent = v_u_49
local v_u_53 = Instance.new("Frame")
v_u_53.BackgroundTransparency = 1
v_u_53.Name = "UIGridFrame"
v_u_53.Selectable = false
v_u_53.Size = UDim2.new(1, -10, 1, 0)
v_u_53.Position = UDim2.fromOffset(5, 0)
v_u_53.Parent = v_u_52
local v54 = Instance.new("UIGridLayout")
v54.SortOrder = Enum.SortOrder.LayoutOrder
v54.CellSize = UDim2.fromOffset(v_u_27, v_u_27)
v54.CellPadding = UDim2.fromOffset(5, 5)
v54.Parent = v_u_53
local v_u_55 = Instance.new("ImageButton")
v_u_55.Name = "BackpackToggle"
v_u_55.AutoButtonColor = true
v_u_55.BackgroundColor3 = Color3.new(0, 0, 0)
v_u_55.BackgroundTransparency = 0.5
v_u_55.Image = "rbxasset://textures/ui/TopBar/inventoryOff.png"
v_u_55.Size = UDim2.fromOffset(36, 36)
v_u_55.AnchorPoint = Vector2.new(0.5, 1)
v_u_55.Position = UDim2.new(0.965, 0, 0.2, 0)
v_u_55.Parent = v_u_46
local v56 = Instance.new("UICorner")
v56.CornerRadius = UDim.new(1, 0)
v56.Parent = v_u_55
local function v_u_62() -- name: adjustHotbarFrames
    -- upvalues: (copy) v_u_49, (copy) v_u_28, (ref) v_u_35, (copy) v_u_36
    local v57 = v_u_49.Visible
    local v58 = v57 and v_u_28 or v_u_35
    local v59 = 0
    for v60 = 1, v_u_28 do
        local v61 = v_u_36[v60]
        if v61.Tool or v57 then
            v59 = v59 + 1
            v61:Readjust(v59, v58)
            v61.Frame.Visible = true
        else
            v61.Frame.Visible = false
        end
    end
end
local function v_u_67() -- name: updateScrollerCanvas
    -- upvalues: (copy) v_u_52, (copy) v_u_27, (copy) v_u_53
    local v63 = v_u_52.AbsoluteSize.X / (v_u_27 + 5)
    local v64 = math.floor(v63)
    local v65 = (#v_u_53:GetChildren() - 1) / math.max(1, v64)
    local v66 = math.ceil(v65) * (v_u_27 + 5) + 5
    v_u_52.CanvasSize = UDim2.fromOffset(0, v66)
end
local function v_u_70() -- name: adjustInventoryFrames
    -- upvalues: (copy) v_u_28, (copy) v_u_36, (copy) v_u_67
    for v68 = v_u_28 + 1, #v_u_36 do
        local v69 = v_u_36[v68]
        v69.Frame.LayoutOrder = v69.Index
        v69.Frame.Visible = v69.Tool ~= nil
    end
    v_u_67()
end
local function v71() -- name: layoutAll
    -- upvalues: (copy) v_u_48, (copy) v_u_28, (copy) v_u_27, (copy) v_u_49, (copy) v_u_29, (copy) v_u_25, (copy) v_u_52, (copy) v_u_62, (copy) v_u_70
    v_u_48.Size = UDim2.fromOffset(5 + v_u_28 * (v_u_27 + 5), 5 + v_u_27 + 5)
    v_u_48.Position = UDim2.new(0.5, -v_u_48.Size.X.Offset / 2, 1, -v_u_48.Size.Y.Offset)
    v_u_49.Size = UDim2.fromOffset(v_u_48.Size.X.Offset, v_u_48.Size.Y.Offset * v_u_29 + 40 + (v_u_25 and 80 or 0))
    v_u_49.Position = UDim2.new(0.5, -v_u_49.Size.X.Offset / 2, 1, v_u_48.Position.Y.Offset - v_u_49.Size.Y.Offset)
    v_u_52.Size = UDim2.new(1, v_u_52.ScrollBarThickness + 1, 1, -40 - (v_u_25 and 80 or 0))
    v_u_52.Position = UDim2.fromOffset(0, 40 + (v_u_25 and 40 or 0))
    v_u_62()
    v_u_70()
end
local function v_u_163(p72, p73) -- name: makeSlot
    -- upvalues: (copy) v_u_36, (copy) v_u_13, (copy) v_u_48, (copy) v_u_27, (ref) v_u_42, (ref) v_u_40, (copy) v_u_12, (copy) v_u_28, (copy) v_u_49, (copy) v_u_3, (ref) v_u_35, (ref) v_u_30, (ref) v_u_34, (copy) v_u_2, (copy) v_u_37, (ref) v_u_38, (copy) v_u_67, (ref) v_u_43, (ref) v_u_41, (ref) v_u_44, (copy) v_u_11, (copy) v_u_14, (copy) v_u_15, (copy) v_u_16, (copy) v_u_20, (copy) v_u_26, (copy) v_u_11, (copy) v_u_163, (copy) v_u_53, (ref) v_u_33, (copy) v_u_39, (copy) v_u_52
    local v74 = p73 or #v_u_36 + 1
    local v_u_75 = {
        ["Tool"] = nil,
        ["Index"] = nil,
        ["Frame"] = nil,
        ["Index"] = v74
    }
    local v_u_76 = nil
    local v_u_77 = nil
    local v_u_78 = nil
    local v_u_79 = nil
    local v_u_80 = nil
    local v_u_81 = nil
    local v_u_82 = nil
    function v_u_75.Readjust(_, p83, p84) -- name: Readjust
        -- upvalues: (ref) v_u_48, (ref) v_u_27, (ref) v_u_76
        local v85 = v_u_48.Size.X.Offset / 2
        local v86 = 5 + v_u_27
        local v87 = p83 - (p84 / 2 + 0.5)
        v_u_76.Position = UDim2.fromOffset(v85 - v_u_27 / 2 + v86 * v87, 5)
    end
    function v_u_75.UpdateEquipView(p88, p89) -- name: UpdateEquipView
        -- upvalues: (ref) v_u_42, (ref) v_u_40, (copy) v_u_75, (ref) v_u_81, (ref) v_u_12, (ref) v_u_76, (ref) v_u_13
        if p89 == true then
            if v_u_81 then
                v_u_81.Parent = nil
            end
            if v_u_76 then
                v_u_76.SelectionImageObject = nil
                v_u_76.BackgroundTransparency = v_u_76.Draggable and 0 or v_u_13
            end
            return
        else
            local v90 = p88.Tool
            local v91
            if v90 == nil then
                v91 = false
            else
                v91 = v90.Parent == v_u_42
            end
            if v91 then
                v_u_40 = v_u_75
                if not v_u_81 then
                    v_u_81 = Instance.new("UIStroke")
                    v_u_81.Name = "Border"
                    v_u_81.Thickness = 5
                    v_u_81.Color = v_u_12
                    v_u_81.LineJoinMode = Enum.LineJoinMode.Miter
                    v_u_81.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    v_u_81.BorderStrokePosition = Enum.BorderStrokePosition.Inner
                end
                v_u_81.Parent = v_u_76
                if v_u_76 then
                    v_u_76.SelectionImageObject = nil
                    v_u_76.BackgroundTransparency = v_u_76.Draggable and 0 or v_u_13
                end
            else
                if v_u_81 then
                    v_u_81.Parent = nil
                end
                if v_u_76 then
                    v_u_76.SelectionImageObject = nil
                    v_u_76.BackgroundTransparency = v_u_76.Draggable and 0 or v_u_13
                end
            end
        end
    end
    function v_u_75.IsEquipped(p92) -- name: IsEquipped
        -- upvalues: (ref) v_u_42
        local v93 = p92.Tool
        local v94
        if v93 == nil then
            v94 = false
        else
            v94 = v93.Parent == v_u_42
        end
        return v94
    end
    function v_u_75.Fill(p95, p_u_96) -- name: Fill
        -- upvalues: (ref) v_u_77, (ref) v_u_78, (ref) v_u_79, (ref) v_u_82, (ref) v_u_28, (ref) v_u_49, (ref) v_u_3, (ref) v_u_76, (ref) v_u_35, (ref) v_u_30, (ref) v_u_34, (ref) v_u_2, (ref) v_u_37, (ref) v_u_38, (ref) v_u_36
        if not p_u_96 then
            return p95:Clear()
        end
        p95.Tool = p_u_96
        local function v_u_98() -- name: applyToolProps
            -- upvalues: (copy) p_u_96, (ref) v_u_77, (ref) v_u_78, (ref) v_u_79
            local v97 = p_u_96.TextureId or ""
            if v97:match("^rbxassetid://%d+$") or v97:match("%d+$") then
                v_u_77.Image = v97
                v_u_77.Visible = true
                v_u_78.Visible = false
            else
                v_u_77.Image = ""
                v_u_77.Visible = false
                v_u_78.Visible = true
            end
            v_u_78.Text = p_u_96.Name
            if v_u_79 and p_u_96:IsA("Tool") then
                v_u_79.Text = p_u_96.ToolTip
                v_u_79.Size = UDim2.fromOffset(0, 16)
                v_u_79.Position = UDim2.new(0.5, 0, 0, -5)
            end
        end
        v_u_98()
        if v_u_82 then
            v_u_82:Disconnect()
            v_u_82 = nil
        end
        v_u_82 = p_u_96.Changed:Connect(function(p99)
            -- upvalues: (copy) v_u_98
            if p99 == "TextureId" or (p99 == "Name" or p99 == "ToolTip") then
                v_u_98()
            end
        end)
        local v100 = p95.Index <= v_u_28
        if (not v100 or v_u_49.Visible) and not v_u_3.VREnabled then
            v_u_76.Draggable = true
        end
        p95:UpdateEquipView()
        if v100 then
            v_u_35 = v_u_35 + 1
            if v_u_30 and (v_u_35 >= 1 and not v_u_34) then
                v_u_34 = true
                v_u_2:BindAction("BackpackHotbarEquip", changeToolFunc, false, Enum.KeyCode.ButtonL1, Enum.KeyCode.ButtonR1)
            end
        end
        v_u_37[p_u_96] = p95
        for v101 = 1, v_u_28 do
            v102 = v_u_36[v101]
            if not v102 or v102.Tool then
                continue
            end
        end
        local v102 = nil
        v_u_38 = v102
    end
    function v_u_75.Clear(p103) -- name: Clear
        -- upvalues: (ref) v_u_82, (ref) v_u_77, (ref) v_u_78, (ref) v_u_79, (ref) v_u_76, (ref) v_u_28, (ref) v_u_35, (ref) v_u_34, (ref) v_u_2, (ref) v_u_37, (ref) v_u_38, (ref) v_u_36
        if p103.Tool then
            if v_u_82 then
                v_u_82:Disconnect()
                v_u_82 = nil
            end
            v_u_77.Image = ""
            v_u_78.Text = ""
            if v_u_79 then
                v_u_79.Text = ""
                v_u_79.Visible = false
            end
            v_u_76.Draggable = false
            p103:UpdateEquipView(true)
            if p103.Index <= v_u_28 then
                v_u_35 = v_u_35 - 1
                if v_u_35 < 1 then
                    v_u_34 = false
                    v_u_2:UnbindAction("BackpackHotbarEquip")
                end
            end
            if p103.Tool then
                v_u_37[p103.Tool] = nil
            end
            p103.Tool = nil
            for v104 = 1, v_u_28 do
                v105 = v_u_36[v104]
                if not v105 or v105.Tool then
                    continue
                end
            end
            local v105 = nil
            v_u_38 = v105
        end
    end
    function v_u_75.Delete(p106) -- name: Delete
        -- upvalues: (ref) v_u_76, (ref) v_u_36, (ref) v_u_67
        v_u_76:Destroy()
        table.remove(v_u_36, p106.Index)
        local v107 = #v_u_36
        for v108 = p106.Index, v107 do
            v_u_36[v108]:SlideBack()
        end
        v_u_67()
    end
    function v_u_75.Swap(p109, p110) -- name: Swap
        local v111 = p109.Tool
        local v112 = p110.Tool
        p109:Clear()
        if v112 then
            p110:Clear()
            p109:Fill(v112)
        end
        if v111 then
            p110:Fill(v111)
        else
            p110:Clear()
        end
    end
    function v_u_75.SlideBack(p113) -- name: SlideBack
        -- upvalues: (ref) v_u_76
        p113.Index = p113.Index - 1
        local v114 = v_u_76
        local v115 = p113.Index
        v114.Name = tostring(v115)
        v_u_76.LayoutOrder = p113.Index
    end
    function v_u_75.TurnNumber(_, p116) -- name: TurnNumber
        -- upvalues: (ref) v_u_80
        if v_u_80 then
            v_u_80.Visible = p116
        end
    end
    function v_u_75.SetClickability(p117, p118) -- name: SetClickability
        -- upvalues: (ref) v_u_3, (ref) v_u_76, (ref) v_u_13
        if p117.Tool then
            if v_u_3.VREnabled then
                v_u_76.Draggable = false
            else
                v_u_76.Draggable = not p118
            end
            if v_u_76 then
                v_u_76.SelectionImageObject = nil
                v_u_76.BackgroundTransparency = v_u_76.Draggable and 0 or v_u_13
            end
        end
    end
    function v_u_75.CheckTerms(p119, p120) -- name: CheckTerms
        -- upvalues: (ref) v_u_78, (ref) v_u_79
        local v121 = 0
        local v122
        if p119.Tool then
            v122 = v121
            for v123 in pairs(p120) do
                local _, v124 = v_u_78.Text:lower():gsub(v123, "")
                v121 = v122 + v124
                if v_u_79 then
                    local _, v125 = v_u_79.Text:lower():gsub(v123, "")
                    v121 = v121 + v125
                    v122 = v121
                else
                    v122 = v121
                end
            end
        else
            v122 = v121
        end
        return v122
    end
    function v_u_75.Select(_) -- name: Select
        -- upvalues: (copy) v_u_75, (ref) v_u_42, (ref) v_u_43, (ref) v_u_41, (ref) v_u_37, (ref) v_u_44
        local v126 = v_u_75.Tool
        if v126 then
            local v127
            if v126 == nil then
                v127 = false
            else
                v127 = v126.Parent == v_u_42
            end
            if v127 then
                if v_u_43 then
                    v_u_43:UnequipTools()
                    if v_u_41 then
                        v_u_41:ToggleSelect()
                        v_u_37[v_u_41]:UpdateEquipView()
                        v_u_41 = nil
                        return
                    end
                end
            elseif v126.Parent == v_u_44 then
                if v_u_43 then
                    v_u_43:UnequipTools()
                    if v_u_41 then
                        v_u_41:ToggleSelect()
                        v_u_37[v_u_41]:UpdateEquipView()
                        v_u_41 = nil
                    end
                end
                v_u_43:EquipTool(v126)
            end
        end
    end
    v_u_76 = Instance.new("TextButton")
    v_u_76.Name = tostring(v74)
    v_u_76.BackgroundColor3 = v_u_11
    v_u_76.BorderColor3 = v_u_14
    v_u_76.Text = ""
    v_u_76.BorderSizePixel = 0
    v_u_76.Size = UDim2.fromOffset(v_u_27, v_u_27)
    v_u_76.Active = true
    v_u_76.Draggable = false
    v_u_76.BackgroundTransparency = v_u_13
    v_u_76.MouseButton1Click:Connect(function()
        -- upvalues: (copy) v_u_75
        changeSlot(v_u_75)
    end)
    v_u_75.Frame = v_u_76
    v_u_77 = Instance.new("ImageLabel")
    v_u_77.BackgroundTransparency = 1
    v_u_77.Name = "Icon"
    v_u_77.Size = UDim2.fromScale(1, 1)
    v_u_77.Position = UDim2.fromScale(0.5, 0.5)
    v_u_77.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_77.Parent = v_u_76
    v_u_78 = Instance.new("TextLabel")
    v_u_78.BackgroundTransparency = 1
    v_u_78.Name = "ToolName"
    v_u_78.Text = ""
    v_u_78.TextColor3 = v_u_15
    v_u_78.TextStrokeTransparency = 1
    v_u_78.TextStrokeColor3 = v_u_16
    v_u_78.FontFace = Font.new(v_u_20.Family, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    v_u_78.TextSize = v_u_26
    v_u_78.Size = UDim2.new(1, -10, 1, -10)
    v_u_78.Position = UDim2.fromScale(0.5, 0.5)
    v_u_78.AnchorPoint = Vector2.new(0.5, 0.5)
    v_u_78.TextWrapped = true
    v_u_78.TextTruncate = Enum.TextTruncate.AtEnd
    v_u_78.Parent = v_u_76
    v_u_76.LayoutOrder = v74
    if v74 <= v_u_28 then
        v_u_79 = Instance.new("TextLabel")
        v_u_79.Name = "ToolTip"
        v_u_79.Text = ""
        v_u_79.Size = UDim2.fromScale(1, 1)
        v_u_79.TextColor3 = v_u_15
        v_u_79.TextStrokeTransparency = 1
        v_u_79.TextStrokeColor3 = v_u_16
        v_u_79.FontFace = Font.new(v_u_20.Family, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
        v_u_79.TextSize = v_u_26
        v_u_79.ZIndex = 2
        v_u_79.TextWrapped = false
        v_u_79.TextYAlignment = Enum.TextYAlignment.Center
        v_u_79.BackgroundColor3 = v_u_11
        v_u_79.BackgroundTransparency = v_u_13
        v_u_79.AnchorPoint = Vector2.new(0.5, 1)
        v_u_79.BorderSizePixel = 0
        v_u_79.Visible = false
        v_u_79.Parent = v_u_76
        local v128 = Instance.new("UIPadding")
        v128.PaddingLeft = UDim.new(0, 4)
        v128.PaddingRight = UDim.new(0, 4)
        v128.PaddingTop = UDim.new(0, 4)
        v128.PaddingBottom = UDim.new(0, 4)
        v128.Parent = v_u_79
        v_u_76.MouseEnter:Connect(function()
            -- upvalues: (ref) v_u_79
            if v_u_79.Text ~= "" then
                v_u_79.Visible = true
            end
        end)
        v_u_76.MouseLeave:Connect(function()
            -- upvalues: (ref) v_u_79
            v_u_79.Visible = false
        end)
        function v_u_75.MoveToInventory(p129) -- name: MoveToInventory
            -- upvalues: (copy) v_u_75, (ref) v_u_28, (ref) v_u_163, (ref) v_u_53, (ref) v_u_42, (ref) v_u_43, (ref) v_u_41, (ref) v_u_37, (ref) v_u_33, (ref) v_u_49
            if v_u_75.Index <= v_u_28 then
                local v130 = v_u_75.Tool
                p129:Clear()
                local v131 = v_u_163(v_u_53)
                v131:Fill(v130)
                if v130 then
                    local v132
                    if v130 == nil then
                        v132 = false
                    else
                        v132 = v130.Parent == v_u_42
                    end
                    if v132 and v_u_43 then
                        v_u_43:UnequipTools()
                        if v_u_41 then
                            v_u_41:ToggleSelect()
                            v_u_37[v_u_41]:UpdateEquipView()
                            v_u_41 = nil
                        end
                    end
                end
                if v_u_33 then
                    v131.Frame.Visible = false
                    v131.Parent = v_u_49
                end
            end
        end
        if v74 < 10 or v74 == v_u_28 then
            local v133 = v74 < 10 and (v74 or 0) or 0
            v_u_80 = Instance.new("TextLabel")
            v_u_80.BackgroundTransparency = 1
            v_u_80.Name = "Number"
            v_u_80.TextColor3 = v_u_15
            v_u_80.TextStrokeTransparency = 1
            v_u_80.TextStrokeColor3 = v_u_16
            v_u_80.TextSize = v_u_26
            v_u_80.Text = tostring(v133)
            v_u_80.FontFace = Font.new(v_u_20.Family, Enum.FontWeight.Heavy, Enum.FontStyle.Normal)
            v_u_80.Size = UDim2.fromScale(0.4, 0.4)
            v_u_80.Visible = false
            v_u_80.Parent = v_u_76
        end
    end
    local v_u_134 = v_u_76.Position
    local v_u_135 = 0
    local v_u_136 = nil
    local v_u_137 = nil
    local v_u_138 = true
    v_u_76.DragBegin:Connect(function(p139)
        -- upvalues: (ref) v_u_39, (ref) v_u_76, (ref) v_u_134, (ref) v_u_77, (ref) v_u_78, (ref) v_u_138, (ref) v_u_52
        v_u_39[v_u_76] = true
        v_u_134 = p139
        v_u_76.BorderSizePixel = 2
        v_u_76.ZIndex = 2
        v_u_77.ZIndex = 2
        v_u_78.ZIndex = 2
        v_u_138 = v_u_52.ScrollingEnabled
        v_u_52.ScrollingEnabled = false
    end)
    v_u_76.DragStopped:Connect(function(p140, p141)
        -- upvalues: (ref) v_u_137, (ref) v_u_52, (ref) v_u_138, (ref) v_u_76, (ref) v_u_134, (ref) v_u_136, (ref) v_u_77, (ref) v_u_78, (ref) v_u_39, (copy) v_u_75, (ref) v_u_49, (ref) v_u_28, (ref) v_u_135, (ref) v_u_38, (ref) v_u_48, (ref) v_u_36, (ref) v_u_42, (ref) v_u_43, (ref) v_u_41, (ref) v_u_37, (ref) v_u_33
        if v_u_137 then
            v_u_137:Destroy()
            v_u_137 = nil
        end
        v_u_52.ScrollingEnabled = v_u_138
        local v142 = os.clock()
        v_u_76.Position = v_u_134
        v_u_76.Parent = v_u_136
        v_u_76.BorderSizePixel = 0
        v_u_76.ZIndex = 1
        v_u_77.ZIndex = 1
        v_u_78.ZIndex = 1
        if v_u_136 then
            v_u_136.ZIndex = 1
        end
        v_u_39[v_u_76] = nil
        if v_u_75.Tool then
            local v143 = v_u_49
            local v144 = v143.AbsolutePosition
            local v145 = v143.AbsoluteSize
            local v146
            if v144.X < p140 and (p140 <= v144.X + v145.X and v144.Y < p141) then
                v146 = p141 <= v144.Y + v145.Y
            else
                v146 = false
            end
            if v146 then
                if v_u_75.Index <= v_u_28 then
                    v_u_75:MoveToInventory()
                end
                if v_u_28 < v_u_75.Index and v142 - v_u_135 < 0.5 then
                    if v_u_38 then
                        local v147 = v_u_75.Tool
                        v_u_75:Clear()
                        v_u_38:Fill(v147)
                        v_u_75:Delete()
                        v142 = 0
                    else
                        v142 = 0
                    end
                end
            else
                local v148 = v_u_48
                local v149 = v148.AbsolutePosition
                local v150 = v148.AbsoluteSize
                local v151
                if v149.X < p140 and (p140 <= v149.X + v150.X and v149.Y < p141) then
                    v151 = p141 <= v149.Y + v150.Y
                else
                    v151 = false
                end
                if v151 then
                    local v152 = { (1 / 0), nil }
                    for v153 = 1, v_u_28 do
                        local v154 = v_u_36[v153]
                        local v155 = v154.Frame
                        local v156 = Vector2.new(p140, p141)
                        local v157 = (v155.AbsolutePosition + v155.AbsoluteSize / 2 - v156).Magnitude
                        if v157 >= v152[1] then
                            continue
                        end
                        v152 = { v157, v154 }
                    end
                    local v158 = v152[2]
                    if v158 ~= v_u_75 then
                        v_u_75:Swap(v158)
                        if v_u_28 < v_u_75.Index then
                            local v159 = v_u_75.Tool
                            if v159 then
                                local v160
                                if v159 == nil then
                                    v160 = false
                                else
                                    v160 = v159.Parent == v_u_42
                                end
                                if v160 and v_u_43 then
                                    v_u_43:UnequipTools()
                                    if v_u_41 then
                                        v_u_41:ToggleSelect()
                                        v_u_37[v_u_41]:UpdateEquipView()
                                        v_u_41 = nil
                                    end
                                end
                                if v_u_33 then
                                    v_u_75.Frame.Visible = false
                                    v_u_75.Frame.Parent = v_u_49
                                end
                            else
                                v_u_75:Delete()
                            end
                        end
                    end
                elseif v_u_75.Index <= v_u_28 then
                    v_u_75:MoveToInventory()
                end
            end
            v_u_135 = v142
        end
    end)
    v_u_76.DragBegin:Connect(function()
        -- upvalues: (ref) v_u_136, (ref) v_u_76, (ref) v_u_53, (ref) v_u_49, (ref) v_u_137
        v_u_136 = v_u_76.Parent
        if v_u_136 == v_u_53 then
            local v161 = UDim2.new(0, v_u_76.AbsolutePosition.X - v_u_49.AbsolutePosition.X, 0, v_u_76.AbsolutePosition.Y - v_u_49.AbsolutePosition.Y)
            v_u_76.Parent = v_u_49
            v_u_76.Position = v161
            v_u_137 = Instance.new("Frame")
            v_u_137.Name = "FakeSlot"
            v_u_137.LayoutOrder = v_u_76.LayoutOrder
            v_u_137.Size = v_u_76.Size
            v_u_137.BackgroundTransparency = 1
            v_u_137.Parent = v_u_53
        end
    end)
    v_u_76.Parent = p72
    v_u_36[v74] = v_u_75
    if v_u_28 < v74 then
        v_u_67()
        if v_u_49.Visible and not v_u_33 then
            local v162 = v_u_52.CanvasSize.Y.Offset - v_u_52.AbsoluteSize.Y
            v_u_52.CanvasPosition = Vector2.new(0, (math.max(0, v162)))
        end
    end
    return v_u_75
end
local v_u_164 = nil
local v_u_165 = nil
function changeToolFunc(_, p166, p_u_167) -- name: changeToolFunc
    -- upvalues: (ref) v_u_164, (ref) v_u_165, (ref) v_u_43, (ref) v_u_41, (copy) v_u_37, (copy) v_u_28, (copy) v_u_36, (ref) v_u_40
    if p166 == Enum.UserInputState.Begin then
        if v_u_164 then
            local v168 = v_u_164.KeyCode
            local v169 = p_u_167.KeyCode
            if (v168 == Enum.KeyCode.ButtonR1 and v169 == Enum.KeyCode.ButtonL1 or v168 == Enum.KeyCode.ButtonL1 and v169 == Enum.KeyCode.ButtonR1) and os.clock() - (v_u_165 or 0) <= 0.06 then
                if v_u_43 then
                    v_u_43:UnequipTools()
                    if v_u_41 then
                        v_u_41:ToggleSelect()
                        v_u_37[v_u_41]:UpdateEquipView()
                        v_u_41 = nil
                    end
                end
                v_u_164 = p_u_167
                v_u_165 = os.clock()
                return
            end
        end
        v_u_164 = p_u_167
        v_u_165 = os.clock()
        task.delay(0.06, function()
            -- upvalues: (ref) v_u_164, (copy) p_u_167, (ref) v_u_28, (ref) v_u_36, (ref) v_u_43, (ref) v_u_41, (ref) v_u_37, (ref) v_u_40
            if v_u_164 == p_u_167 then
                local v170 = p_u_167.KeyCode == Enum.KeyCode.ButtonL1 and -1 or 1
                for v171 = 1, v_u_28 do
                    if not v_u_36[v171]:IsEquipped() then
                        continue
                    end
                    local v172 = v171 + v170
                    local v173
                    if v_u_28 < v172 then
                        v172 = 1
                        v173 = true
                    else
                        v173 = false
                    end
                    if v172 < 1 then
                        v172 = v_u_28
                        v173 = true
                    end
                    local v174 = v172
                    while not v_u_36[v172].Tool do
                        v172 = v172 + v170
                        if v172 == v174 then
                            return
                        end
                        if v_u_28 < v172 then
                            v172 = 1
                            v173 = true
                        end
                        if v172 >= 1 then
                            continue
                        end
                        v172 = v_u_28
                        v173 = true
                    end
                    if v173 then
                        if v_u_43 then
                            v_u_43:UnequipTools()
                            if v_u_41 then
                                v_u_41:ToggleSelect()
                                v_u_37[v_u_41]:UpdateEquipView()
                                v_u_41 = nil
                            end
                        end
                        v_u_40 = nil
                    else
                        v_u_36[v172]:Select()
                    end
                end
                if v_u_40 and v_u_40.Tool then
                    v_u_40:Select()
                else
                    for v175 = v170 == -1 and (v_u_28 or 1) or 1, v170 == -1 and 1 or v_u_28, v170 do
                        if not v_u_36[v175].Tool then
                            continue
                        end
                        v_u_36[v175]:Select()
                        return
                    end
                end
            else
                return
            end
        end)
    end
end
function changeSlot(p_u_176) -- name: changeSlot
    -- upvalues: (copy) v_u_6, (copy) v_u_49, (copy) v_u_5, (copy) v_u_36, (copy) v_u_50, (copy) v_u_28
    local v177 = not v_u_6.VREnabled or v_u_49.Visible
    if p_u_176.Frame == v_u_5.SelectedObject and v177 then
        for v178 = 1, #v_u_36 do
            if v_u_36[v178].Frame.BorderSizePixel <= 0 then
                continue
            end
            v179 = v_u_36[v178]
        end
        local v179 = nil
        if not v179 then
            local v_u_180 = p_u_176.Frame.Size
            local v_u_181 = p_u_176.Frame.Position
            p_u_176.Frame:TweenSizeAndPosition(v_u_180 + UDim2.fromOffset(10, 10), v_u_181 - UDim2.fromOffset(5, 5), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.1, true, function()
                -- upvalues: (copy) p_u_176, (copy) v_u_180, (copy) v_u_181
                p_u_176.Frame:TweenSizeAndPosition(v_u_180, v_u_181, Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.1, true)
            end)
            p_u_176.Frame.BorderSizePixel = 3
            v_u_50.SelectionImageObject.Visible = true
            return
        end
        v179.Frame.BorderSizePixel = 0
        if v179 ~= p_u_176 then
            p_u_176:Swap(v179)
            v_u_50.SelectionImageObject.Visible = false
            if v_u_28 < p_u_176.Index and not p_u_176.Tool then
                if v_u_5.SelectedObject == p_u_176.Frame then
                    v_u_5.SelectedObject = v179.Frame
                end
                p_u_176:Delete()
            end
            if v_u_28 < v179.Index and not v179.Tool then
                if v_u_5.SelectedObject == v179.Frame then
                    v_u_5.SelectedObject = p_u_176.Frame
                end
                v179:Delete()
                return
            end
        end
    else
        p_u_176:Select()
        v_u_50.SelectionImageObject.Visible = false
    end
end
v_u_50.MouseButton1Click:Connect(function() -- name: vrMoveSlotToInventory
    -- upvalues: (copy) v_u_6, (copy) v_u_36, (copy) v_u_50
    if v_u_6.VREnabled then
        for v182 = 1, #v_u_36 do
            if v_u_36[v182].Frame.BorderSizePixel <= 0 then
                continue
            end
            v183 = v_u_36[v182]
        end
        local v183 = nil
        if v183 and v183.Tool then
            v183.Frame.BorderSizePixel = 0
            v183:MoveToInventory()
            v_u_50.SelectionImageObject.Visible = false
        end
    end
end)
local v_u_184 = Instance.new("Frame")
v_u_184.Name = "Search"
v_u_184.BackgroundColor3 = v17
v_u_184.BackgroundTransparency = v_u_18
v_u_184.Size = UDim2.fromOffset(190, 30)
v_u_184.Position = UDim2.new(1, -v_u_184.Size.X.Offset - 5, 0, 5)
v_u_184.Parent = v_u_49
local v185 = Instance.new("UIStroke")
v185.Color = v19
v185.Thickness = 1
v185.Transparency = 0.8
v185.LineJoinMode = Enum.LineJoinMode.Miter
v185.Parent = v_u_184
local v_u_186 = Instance.new("TextBox")
v_u_186.BackgroundTransparency = 1
v_u_186.Name = "TextBox"
v_u_186.Text = ""
v_u_186.TextColor3 = v_u_15
v_u_186.TextStrokeTransparency = 1
v_u_186.TextStrokeColor3 = v_u_16
v_u_186.FontFace = Font.new(v_u_20.Family, Enum.FontWeight.Medium, Enum.FontStyle.Normal)
v_u_186.PlaceholderText = "Search"
v_u_186.TextTransparency = 0
v_u_186.ClearTextOnFocus = false
v_u_186.TextTruncate = Enum.TextTruncate.AtEnd
v_u_186.TextSize = v_u_26
v_u_186.TextScaled = true
v_u_186.TextXAlignment = Enum.TextXAlignment.Left
v_u_186.TextYAlignment = Enum.TextYAlignment.Center
v_u_186.Size = UDim2.fromOffset(154, 14)
v_u_186.AnchorPoint = Vector2.new(0, 0.5)
v_u_186.Position = UDim2.new(0, 8, 0.5, 0)
v_u_186.Parent = v_u_184
local v_u_187 = Instance.new("TextButton")
v_u_187.Name = "Clear"
v_u_187.Text = ""
v_u_187.Size = UDim2.fromOffset(30, 30)
v_u_187.Position = UDim2.new(1, -v_u_187.Size.X.Offset, 0.5, -v_u_187.Size.Y.Offset / 2)
v_u_187.ZIndex = 4
v_u_187.Visible = false
v_u_187.BackgroundTransparency = 1
v_u_187.Parent = v_u_184
local v188 = Instance.new("ImageButton")
v188.Name = "X"
v188.Image = "rbxasset://textures/ui/InspectMenu/x.png"
v188.BackgroundTransparency = 1
v188.Size = UDim2.fromOffset(v_u_184.Size.Y.Offset - 20, v_u_184.Size.Y.Offset - 20)
v188.AnchorPoint = Vector2.new(0.5, 0.5)
v188.Position = UDim2.fromScale(0.5, 0.5)
v188.ZIndex = 1
v188.BorderSizePixel = 0
v188.Parent = v_u_187
local function v_u_200() -- name: doSearch
    -- upvalues: (copy) v_u_186, (copy) v_u_28, (copy) v_u_36, (copy) v_u_49, (ref) v_u_33, (copy) v_u_53, (copy) v_u_52, (copy) v_u_67, (copy) v_u_187
    local v189 = {}
    for v190 in v_u_186.Text:gmatch("%S+") do
        v189[v190:lower()] = true
    end
    local v191 = {}
    for v192 = v_u_28 + 1, #v_u_36 do
        local v193 = v_u_36[v192]
        local v194 = { v193, (v193:CheckTerms(v189)) }
        table.insert(v191, v194)
        v193.Frame.Visible = false
        v193.Frame.Parent = v_u_49
    end
    table.sort(v191, function(p195, p196)
        return p195[2] > p196[2]
    end)
    v_u_33 = true
    local v197 = 0
    for _, v198 in ipairs(v191) do
        local v199 = v198[1]
        if v198[2] <= 0 then
            continue
        end
        v199.Frame.Visible = true
        v199.Frame.Parent = v_u_53
        v199.Frame.LayoutOrder = v_u_28 + v197
        v197 = v197 + 1
    end
    v_u_52.CanvasPosition = Vector2.new(0, 0)
    v_u_67()
    v_u_187.ZIndex = 3
end
local function v_u_203() -- name: clearResults
    -- upvalues: (copy) v_u_187, (ref) v_u_33, (copy) v_u_28, (copy) v_u_36, (copy) v_u_53, (copy) v_u_67
    if v_u_187.ZIndex > 0 then
        v_u_33 = false
        for v201 = v_u_28 + 1, #v_u_36 do
            local v202 = v_u_36[v201]
            v202.Frame.LayoutOrder = v202.Index
            v202.Frame.Parent = v_u_53
            v202.Frame.Visible = true
        end
        v_u_187.ZIndex = 0
    end
    v_u_67()
end
v_u_186.Changed:Connect(function(p204)
    -- upvalues: (copy) v_u_186, (copy) v_u_203, (copy) v_u_200, (copy) v_u_187
    if p204 == "Text" then
        local v205 = v_u_186.Text
        if v205 == "" then
            v_u_186.TextTransparency = 1
            v_u_203()
        else
            v_u_186.TextTransparency = 0
            v_u_200()
        end
        v_u_187.Visible = v205 ~= ""
    end
end)
v_u_186.FocusLost:Connect(function(p206)
    -- upvalues: (copy) v_u_200
    if p206 then
        v_u_200()
    end
end)
v_u_187.MouseButton1Click:Connect(function() -- name: resetSearch
    -- upvalues: (copy) v_u_203, (copy) v_u_186
    v_u_203()
    v_u_186.Text = ""
end)
local function v212(p207, p208) -- name: makeRoundButton
    local v209 = Instance.new("ImageButton")
    v209.BackgroundTransparency = 1
    v209.Name = p207
    v209.Size = UDim2.fromOffset(40, 40)
    v209.Image = "rbxasset://textures/ui/Keyboard/close_button_background.png"
    local v210 = Instance.new("ImageLabel")
    v210.Name = "Icon"
    v210.BackgroundTransparency = 1
    v210.Size = UDim2.fromScale(0.5, 0.5)
    v210.Position = UDim2.fromScale(0.25, 0.25)
    v210.Image = p208
    v210.Parent = v209
    local v211 = Instance.new("ImageLabel")
    v211.BackgroundTransparency = 1
    v211.Name = "Selection"
    v211.Size = UDim2.fromScale(0.9, 0.9)
    v211.Position = UDim2.fromScale(0.05, 0.05)
    v211.Image = "rbxasset://textures/ui/Keyboard/close_button_selection.png"
    v209.SelectionImageObject = v211
    return v209, v210, v211
end
local v_u_213, v214 = v212("ScrollUp", "rbxasset://textures/ui/Backpack/ScrollUpArrow.png")
v_u_213.Size = UDim2.fromOffset(34, 34)
v_u_213.Position = UDim2.new(0.5, -v_u_213.Size.X.Offset / 2, 0, 43)
v214.Position = v214.Position - UDim2.fromOffset(0, 2)
v_u_213.Parent = v_u_49
v_u_213.MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_52, (copy) v_u_27
    local v215 = v_u_52.CanvasPosition.Y - (5 + v_u_27)
    local v216 = v_u_52.CanvasSize.Y.Offset - v_u_52.AbsoluteWindowSize.Y
    local v217 = math.max(0, v216)
    local v218 = math.min(v217, v215)
    local v219 = math.max(0, v218)
    v_u_52.CanvasPosition = Vector2.new(0, v219)
end)
local v_u_220, v221 = v212("ScrollDown", "rbxasset://textures/ui/Backpack/ScrollUpArrow.png")
v_u_220.Rotation = 180
v221.Position = v221.Position - UDim2.fromOffset(0, 2)
v_u_220.Size = UDim2.fromOffset(34, 34)
v_u_220.Position = UDim2.new(0.5, -v_u_220.Size.X.Offset / 2, 1, -v_u_220.Size.Y.Offset - 3)
v_u_220.Parent = v_u_49
v_u_220.MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_52, (copy) v_u_27
    local v222 = v_u_52.CanvasSize.Y.Offset - v_u_52.AbsoluteWindowSize.Y
    local v223 = math.max(0, v222)
    local v224 = v_u_52.CanvasPosition.Y + (5 + v_u_27)
    local v225 = math.min(v223, v224)
    local v226 = math.max(0, v225)
    v_u_52.CanvasPosition = Vector2.new(0, v226)
end)
v_u_52.Changed:Connect(function(p227)
    -- upvalues: (copy) v_u_52, (copy) v_u_213, (copy) v_u_220
    if p227 == "AbsoluteWindowSize" or (p227 == "CanvasPosition" or p227 == "CanvasSize") then
        local v228 = v_u_52.CanvasPosition.Y ~= 0
        local v229 = v_u_52.CanvasPosition.Y < v_u_52.CanvasSize.Y.Offset - v_u_52.AbsoluteWindowSize.Y
        v_u_213.Visible = v228
        v_u_220.Visible = v229
    end
end)
local v_u_230 = v_u_42
local v_u_231 = v_u_43
local v_u_232 = v_u_44
for v233 = 1, v_u_28 do
    local v234 = v_u_163(v_u_48, v233)
    v234.Frame.Visible = false
    if v_u_38 then
        continue
    end
    local v235 = v234
    v_u_38 = v235
end
v71()
local function v240() -- name: setNumbersVisibilityFromLastInput
    -- upvalues: (copy) v_u_3, (copy) v_u_28, (copy) v_u_36
    if v_u_3:GetLastInputType() == Enum.UserInputType.Touch then
        for v236 = 1, v_u_28 do
            v_u_36[v236]:TurnNumber(false)
        end
        return
    elseif v_u_3:GetLastInputType() == Enum.UserInputType.Keyboard or (v_u_3:GetLastInputType() == Enum.UserInputType.MouseMovement or (v_u_3:GetLastInputType() == Enum.UserInputType.MouseButton1 or (v_u_3:GetLastInputType() == Enum.UserInputType.MouseButton2 or v_u_3:GetLastInputType() == Enum.UserInputType.MouseWheel))) then
        for v237 = 1, v_u_28 do
            v_u_36[v237]:TurnNumber(true)
        end
    else
        for _, v238 in pairs({
            Enum.UserInputType.Gamepad1,
            Enum.UserInputType.Gamepad2,
            Enum.UserInputType.Gamepad3,
            Enum.UserInputType.Gamepad4,
            Enum.UserInputType.Gamepad5,
            Enum.UserInputType.Gamepad6,
            Enum.UserInputType.Gamepad7,
            Enum.UserInputType.Gamepad8
        }) do
            if v_u_3:GetLastInputType() ~= v238 then
                continue
            end
            for v239 = 1, v_u_28 do
                v_u_36[v239]:TurnNumber(false)
            end
            return
        end
    end
end
local function v242() -- name: setBackpackGuiEnabledFromMenu
    -- upvalues: (ref) v_u_30, (copy) v_u_5, (copy) v_u_47, (copy) v_u_55
    local v241 = v_u_30
    if v241 then
        v241 = not v_u_5.MenuIsOpen
    end
    v_u_47.Visible = v241
    v_u_55.Visible = v241
end
local function v_u_246() -- name: toggleInventory
    -- upvalues: (copy) v_u_39, (copy) v_u_49, (ref) v_u_31, (copy) v_u_55, (copy) v_u_62, (copy) v_u_48, (copy) v_u_28, (copy) v_u_36, (copy) v_u_2, (copy) v_u_5
    if next(v_u_39) then
        return
    else
        v_u_49.Visible = not v_u_49.Visible
        v_u_31 = v_u_49.Visible
        v_u_55.Image = v_u_31 and "rbxasset://textures/ui/TopBar/inventoryOn.png" or "rbxasset://textures/ui/TopBar/inventoryOff.png"
        v_u_62()
        v_u_48.Active = not v_u_48.Active
        for v243 = 1, v_u_28 do
            v_u_36[v243]:SetClickability(not v_u_31)
        end
        if v_u_31 then
            v_u_2:BindAction("BackpackRemoveSlot", function(_, p244)
                -- upvalues: (ref) v_u_5, (ref) v_u_28, (ref) v_u_36
                if p244 == Enum.UserInputState.Begin then
                    if v_u_5.SelectedObject then
                        for v245 = 1, v_u_28 do
                            if v_u_36[v245].Frame ~= v_u_5.SelectedObject or not v_u_36[v245].Tool then
                                continue
                            end
                            v_u_36[v245]:MoveToInventory()
                            return
                        end
                    end
                else
                    return
                end
            end, false, Enum.KeyCode.ButtonX)
        else
            v_u_2:UnbindAction("BackpackRemoveSlot")
        end
    end
end
v_u_55.MouseButton1Click:Connect(function()
    -- upvalues: (copy) v_u_49, (ref) v_u_31, (copy) v_u_55, (copy) v_u_62, (copy) v_u_28, (copy) v_u_36
    if v_u_49.Visible then
        v_u_49.Visible = false
        v_u_31 = false
        v_u_55.Image = "rbxasset://textures/ui/TopBar/inventoryOff.png"
    else
        v_u_49.Visible = true
        v_u_31 = true
        v_u_55.Image = "rbxasset://textures/ui/TopBar/inventoryOn.png"
    end
    v_u_62()
    for v247 = 1, v_u_28 do
        v_u_36[v247]:SetClickability(not v_u_31)
    end
end)
v_u_2:BindAction("BackpackToggleKey", function(_, p248, _)
    -- upvalues: (copy) v_u_246
    if p248 == Enum.UserInputState.Begin then
        v_u_246()
    end
end, false, Enum.KeyCode.Backquote)
local v_u_249 = {
    [Enum.KeyCode.One] = 1,
    [Enum.KeyCode.Two] = 2,
    [Enum.KeyCode.Three] = 3,
    [Enum.KeyCode.Four] = 4,
    [Enum.KeyCode.Five] = 5,
    [Enum.KeyCode.Six] = 6,
    [Enum.KeyCode.Seven] = 7,
    [Enum.KeyCode.Eight] = 8,
    [Enum.KeyCode.Nine] = 9,
    [Enum.KeyCode.Zero] = 10
}
v_u_3.InputBegan:Connect(function(p250, p251)
    -- upvalues: (ref) v_u_30, (copy) v_u_4, (ref) v_u_32, (copy) v_u_249, (copy) v_u_36, (copy) v_u_49, (ref) v_u_31, (copy) v_u_55, (copy) v_u_28, (copy) v_u_62
    if v_u_30 then
        local v252 = v_u_4:FindFirstChildOfClass("ChatInputBarConfiguration")
        if p250.UserInputType == Enum.UserInputType.Keyboard and (not v_u_32 and (v252 and not v252.IsFocused)) then
            local v253 = v_u_249[p250.KeyCode]
            if v253 and v_u_36[v253] then
                v_u_36[v253]:Select()
            end
        end
        if not p251 and (p250.UserInputType == Enum.UserInputType.MouseButton1 or p250.UserInputType == Enum.UserInputType.Touch) and v_u_49.Visible then
            v_u_49.Visible = false
            v_u_31 = false
            v_u_55.Image = "rbxasset://textures/ui/TopBar/inventoryOff.png"
            for v254 = 1, v_u_28 do
                if not v_u_36[v254] then
                    continue
                end
                v_u_36[v254]:SetClickability(true)
            end
            v_u_62()
        end
    end
end)
v_u_3.TextBoxFocused:Connect(function()
    -- upvalues: (ref) v_u_32
    v_u_32 = true
end)
v_u_3.TextBoxFocusReleased:Connect(function()
    -- upvalues: (ref) v_u_32
    v_u_32 = false
end)
v_u_3.LastInputTypeChanged:Connect(v240)
v240()
v_u_5.MenuOpened:Connect(function()
    -- upvalues: (copy) v_u_46
    v_u_46.Enabled = false
end)
v_u_5.MenuClosed:Connect(function()
    -- upvalues: (copy) v_u_46
    v_u_46.Enabled = true
end)
v_u_3.InputBegan:Connect(function(p255, p256)
    -- upvalues: (copy) v_u_21, (ref) v_u_41, (ref) v_u_231, (copy) v_u_37
    if not p256 then
        if p255.KeyCode.Value == v_u_21 and (v_u_41 and v_u_231) then
            v_u_231:UnequipTools()
            if v_u_41 then
                v_u_41:ToggleSelect()
                v_u_37[v_u_41]:UpdateEquipView()
                v_u_41 = nil
            end
        end
    end
end)
local v_u_257 = false
local function v_u_266(p258) -- name: onChildAdded
    -- upvalues: (ref) v_u_230, (ref) v_u_231, (ref) v_u_41, (copy) v_u_37, (ref) v_u_257, (copy) v_u_7, (ref) v_u_38, (copy) v_u_163, (copy) v_u_53, (copy) v_u_36, (ref) v_u_232, (copy) v_u_62, (copy) v_u_28, (copy) v_u_49
    if p258:IsA("Tool") or p258:IsA("HopperBin") then
        local _ = p258.Parent == v_u_230
        if v_u_41 and p258.Parent == v_u_230 then
            v_u_41:ToggleSelect()
            v_u_37[v_u_41]:UpdateEquipView()
            v_u_41 = nil
        end
        if not v_u_257 and (p258.Parent == v_u_230 and not v_u_37[p258]) then
            local v259 = v_u_7:FindFirstChild("StarterGear")
            if v259 and v259:FindFirstChild(p258.Name) then
                v_u_257 = true
                for v260 = (v_u_38 or v_u_163(v_u_53)).Index, 1, -1 do
                    local v261 = v_u_36[v260]
                    local v262 = v260 - 1
                    if v262 > 0 then
                        v_u_36[v262]:Swap(v261)
                    else
                        v261:Fill(p258)
                    end
                end
                for _, v263 in pairs(v_u_230:GetChildren()) do
                    if not v263:IsA("Tool") or v263 == p258 then
                        continue
                    end
                    v263.Parent = v_u_232
                end
                v_u_62()
                return
            end
        end
        local v264 = v_u_37[p258]
        if v264 then
            v264:UpdateEquipView()
        else
            local v265 = v_u_38 or v_u_163(v_u_53)
            v265:Fill(p258)
            if v265.Index <= v_u_28 and not v_u_49.Visible then
                v_u_62()
            end
            if p258:IsA("HopperBin") and p258.Active then
                if v_u_231 then
                    v_u_231:UnequipTools()
                    if v_u_41 then
                        v_u_41:ToggleSelect()
                        v_u_37[v_u_41]:UpdateEquipView()
                        v_u_41 = nil
                    end
                end
                v_u_41 = p258
            end
        end
    else
        if p258:IsA("Humanoid") and p258.Parent == v_u_230 then
            v_u_231 = p258
        end
        return
    end
end
local function v_u_270(p267) -- name: onChildRemoved
    -- upvalues: (ref) v_u_230, (ref) v_u_232, (copy) v_u_37, (copy) v_u_28, (copy) v_u_49, (copy) v_u_62, (ref) v_u_41
    if p267:IsA("Tool") or p267:IsA("HopperBin") then
        local v268 = p267.Parent
        if v268 ~= v_u_230 and v268 ~= v_u_232 then
            local v269 = v_u_37[p267]
            if v269 then
                v269:Clear()
                if v_u_28 < v269.Index then
                    v269:Delete()
                elseif not v_u_49.Visible then
                    v_u_62()
                end
            end
            if p267 == v_u_41 then
                v_u_41 = nil
            end
        end
    else
        return
    end
end
local function v290(p271) -- name: onCharacterAdded
    -- upvalues: (copy) v_u_36, (copy) v_u_28, (ref) v_u_41, (copy) v_u_45, (ref) v_u_230, (copy) v_u_270, (copy) v_u_266, (ref) v_u_232, (copy) v_u_7, (copy) v_u_62
    for v272 = #v_u_36, 1, -1 do
        local v273 = v_u_36[v272]
        if v273.Tool then
            v273:Clear()
        end
        if v_u_28 >= v272 then
            continue
        end
        v273:Delete()
    end
    v_u_41 = nil
    for _, v274 in pairs(v_u_45) do
        v274:Disconnect()
    end
    local v275 = v_u_45
    table.clear(v275)
    v_u_230 = p271
    local v276 = v_u_45
    local v277 = p271.ChildRemoved
    local v278 = v_u_270
    table.insert(v276, v277:Connect(v278))
    local v279 = v_u_45
    local v280 = p271.ChildAdded
    local v281 = v_u_266
    table.insert(v279, v280:Connect(v281))
    for _, v282 in pairs(p271:GetChildren()) do
        v_u_266(v282)
    end
    v_u_232 = v_u_7:WaitForChild("Backpack")
    local v283 = v_u_45
    local v284 = v_u_232.ChildRemoved
    local v285 = v_u_270
    table.insert(v283, v284:Connect(v285))
    local v286 = v_u_45
    local v287 = v_u_232.ChildAdded
    local v288 = v_u_266
    table.insert(v286, v287:Connect(v288))
    for _, v289 in pairs(v_u_232:GetChildren()) do
        v_u_266(v289)
    end
    v_u_62()
end
v_u_7.CharacterAdded:Connect(v290)
if v_u_7.Character then
    v290(v_u_7.Character)
end
v_u_5.MenuOpened:Connect(v242)
v_u_5.MenuClosed:Connect(v242)
if v_u_30 then
    local v291 = not v_u_5.MenuIsOpen
end
v_u_47.Visible = v291
v_u_55.Visible = v291
v_u_5:GetPropertyChangedSignal("PreferredTransparency"):Connect(function() -- name: onPreferredTransparencyChanged
    -- upvalues: (copy) v_u_5, (ref) v_u_10, (copy) v_u_49, (copy) v_u_36, (ref) v_u_18, (copy) v_u_184
    local v292 = v_u_5.PreferredTransparency
    v_u_10 = 0.5 * v292
    v_u_49.BackgroundTransparency = v_u_10
    local v293 = 0.5 * v292
    for _, v294 in ipairs(v_u_36) do
        v294.Frame.BackgroundTransparency = v293
    end
    v_u_18 = 0.2 * v292
    v_u_184.BackgroundTransparency = v_u_18
end)
local v295 = v8:FindFirstChild("BackpackClientCommand")
if not v295 then
    v295 = Instance.new("BindableEvent")
    v295.Name = "BackpackClientCommand"
    v295.Parent = game.ReplicatedStorage
end
local v296 = v8:FindFirstChild("BackpackClientQuery")
if not v296 then
    v296 = Instance.new("BindableFunction")
    v296.Name = "BackpackClientQuery"
    v296.Parent = game.ReplicatedStorage
end
if not v8:FindFirstChild("BackpackStateChanged") then
    local v297 = Instance.new("BindableEvent")
    v297.Name = "BackpackStateChanged"
    v297.Parent = game.ReplicatedStorage
end
v295.Event:Connect(function(p298)
    -- upvalues: (ref) v_u_30, (copy) v_u_5, (copy) v_u_47, (copy) v_u_55
    if p298 == true then
        v_u_30 = true
        local v299 = v_u_30
        if v299 then
            v299 = not v_u_5.MenuIsOpen
        end
        v_u_47.Visible = v299
        v_u_55.Visible = v299
        return
    elseif p298 == false then
        v_u_30 = false
        local v300 = v_u_30
        if v300 then
            v300 = not v_u_5.MenuIsOpen
        end
        v_u_47.Visible = v300
        v_u_55.Visible = v300
    elseif p298 == "toggle" then
        v_u_30 = not v_u_30
        local v301 = v_u_30
        if v301 then
            v301 = not v_u_5.MenuIsOpen
        end
        v_u_47.Visible = v301
        v_u_55.Visible = v301
    end
end)
function v296.OnInvoke(p302)
    -- upvalues: (ref) v_u_31, (ref) v_u_30
    if p302 == "IsOpen" then
        return v_u_31
    end
    if p302 == "IsEnabled" then
        return v_u_30
    end
end
