local v_u_1 = {}
local v_u_2 = require(game.ReplicatedStorage.Modules.Marketplace)
local v_u_3 = require(game.ReplicatedStorage.Modules.Utilities)
local v_u_4 = require(game.ReplicatedStorage.Modules.Maid)
local v_u_5 = game.Players.LocalPlayer
v_u_1.__index = v_u_1
function v_u_1.new(p6, p7, p8) -- name: new
    -- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_5, (copy) v_u_3
    local v9 = v_u_1
    local v10 = setmetatable({}, v9)
    v10.m = v_u_4.new()
    local v11 = script:WaitForChild("SeekerGui"):Clone()
    v11.Parent = v_u_5:WaitForChild("PlayerGui")
    v10.SeekerGui = v11
    v10.m:GiveTask(v11)
    local v12 = v_u_3:makeStat("Highlight", {
        ["Parent"] = nil,
        ["OutlineColor"] = nil,
        ["Name"] = "SeekerHighlight",
        ["FillTransparency"] = 1,
        ["OutlineColor"] = BrickColor.new("Bright purple").Color
    })
    v10.hl = v12
    v10.m:GiveTask(v12)
    v10.WatchingPlayers = p8
    v10.Tier = p6
    v10.EQ = p7
    if v11 then
        local v13 = v11:WaitForChild("MainFrame"):WaitForChild("EQFrame")
        local _ = v13.Position.Y.Scale
        local v14 = v13.Size
        v13.Size = UDim2.new(v13.Size.X.Scale, v13.Size.X.Offset, 0, 0)
        game.TweenService:Create(v13, TweenInfo.new(0.5), {
            ["Size"] = v14
        }):Play()
    end
    return v10
end
function v_u_1.Destroy(p15) -- name: Destroy
    p15.m:DoCleaning()
    p15.SeekerGui = nil
    if p15.hl then
        p15.hl:Destroy()
    end
    p15.hl = nil
    p15.Tier = nil
    p15.EQ = nil
end
function v_u_1.updateSeeker(p_u_16) -- name: updateSeeker
    -- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_3, (copy) v_u_2
    local v_u_17 = nil
    p_u_16.m:GiveTask(game["Run Service"].RenderStepped:Connect(function()
        -- upvalues: (copy) p_u_16, (ref) v_u_5, (ref) v_u_4, (ref) v_u_3, (ref) v_u_2, (ref) v_u_17
        local v_u_18 = p_u_16.WatchingPlayers
        local v19 = p_u_16.Tier
        local v20 = p_u_16.EQ
        p_u_16.SeekerGui.MainFrame.Visible = true
        if v19 then
            for _, v_u_21 in game.Players:GetPlayers() do
                if v_u_21 == v_u_5 then
                    continue
                end
                if not v_u_18[v_u_21.Name] then
                    local v_u_22 = {
                        ["Frame"] = script.PlayerFrame:Clone(),
                        ["_maid"] = v_u_4.new()
                    }
                    v_u_22._maid:GiveTask(v_u_22.Frame)
                    v_u_22.Frame.Parent = p_u_16.SeekerGui.MainFrame.TagFrame
                    v_u_22.Frame.Visible = false
                    v_u_22._maid:GiveTask(v_u_21.CharacterRemoving:Connect(function()
                        -- upvalues: (copy) v_u_22, (copy) v_u_18, (copy) v_u_21
                        v_u_22._maid:DoCleaning()
                        v_u_18[v_u_21.Name] = nil
                    end))
                    v_u_18[v_u_21.Name] = v_u_22
                end
                if not v_u_18[v_u_21.Name] then
                    continue
                end
                local v23 = v_u_18[v_u_21.Name]
                local v24 = game.Players:FindFirstChild(v_u_21.Name)
                if v24 and (v24.Team == game.Teams.Human and (v_u_3:playerHasHRP(v24) and (v24.Character:FindFirstChild("Head") and v24.Character.Head.Transparency < 1))) then
                    local v25 = v24.Character
                    local v26 = v23.Frame.WeaponFrame.Durability
                    local _ = v23.Frame.WeaponFrame
                    local _ = v23.Frame.KeyFrame
                    local v27 = v23.Frame.KnifeFrame
                    local v28 = { "Knife", "Hatchet", "Shotgun" }
                    if v19.Value == 1 then
                        if v_u_5:DistanceFromCharacter(v25:GetPivot().Position) < 20 then
                            v23.Frame.Visible = true
                            v23.Frame.KeyFrame.Visible = false
                            local v29 = v23.Frame
                            local v30 = v25:GetPivot().Position
                            local v31, v32 = workspace.CurrentCamera:WorldToScreenPoint(v30)
                            local _ = workspace.CurrentCamera.ViewportSize
                            local v33 = v29.AbsoluteSize
                            local _ = v31.X
                            local _ = v31.Y
                            local v34 = v31.X - v33.X / 2
                            local v35 = v31.Y - v33.Y / 2
                            v23.Frame.Visible = v32
                            v23.Frame.WeaponFrame.Visible = v25:FindFirstChildWhichIsA("Tool")
                            if v25:FindFirstChildWhichIsA("Tool") then
                                local v36 = v25:FindFirstChildWhichIsA("Tool")
                                if v36:FindFirstChild("Uses") and v36:FindFirstChild("MaxUses") then
                                    v26.Visible = true
                                    v26.Size = UDim2.new(v36.Uses.Value / v36.MaxUses.Value, v26.Size.X.Offset, v26.Size.Y.Scale, v26.Size.Y.Offset)
                                    v26.BackgroundColor3 = Color3.fromHSV(v26.Size.X.Scale * 0.33, 1, 1)
                                else
                                    v23.Frame.WeaponFrame.Visible = false
                                end
                                v23.Frame.WeaponFrame.ImageLabel.Image = v_u_2.Metadata.ItemIcons[v36.Name] or ""
                            end
                            v23.Frame.Position = UDim2.new(0, v34 - v23.Frame.AbsoluteSize.X, 0, v35)
                        else
                            v23.Frame.Visible = false
                        end
                    elseif v19.Value == 2 then
                        if v_u_5:DistanceFromCharacter(v25:GetPivot().Position) < 35 then
                            v23.Frame.Visible = true
                            v26.Visible = true
                            v23.Frame.WeaponFrame.ImageLabel.Image = ""
                            local v37 = v23.Frame
                            local v38 = v25:GetPivot().Position
                            local v39, v40 = workspace.CurrentCamera:WorldToScreenPoint(v38)
                            local _ = workspace.CurrentCamera.ViewportSize
                            local v41 = v37.AbsoluteSize
                            local _ = v39.X
                            local _ = v39.Y
                            local v42 = v39.X - v41.X / 2
                            local v43 = v39.Y - v41.Y / 2
                            v23.Frame.Visible = v40
                            local v44 = false
                            v23.Frame.WeaponFrame.Visible = v25:FindFirstChildWhichIsA("Tool")
                            if v25:FindFirstChildWhichIsA("Tool") then
                                local v45 = v25:FindFirstChildWhichIsA("Tool")
                                if v45:FindFirstChild("Uses") and v45:FindFirstChild("MaxUses") then
                                    v26.Visible = true
                                    v26.Size = UDim2.new(v45.Uses.Value / v45.MaxUses.Value, v26.Size.X.Offset, v26.Size.Y.Scale, v26.Size.Y.Offset)
                                    v26.BackgroundColor3 = Color3.fromHSV(v26.Size.X.Scale * 0.33, 1, 1)
                                    v44 = true
                                else
                                    v23.Frame.WeaponFrame.Visible = false
                                end
                                v23.Frame.WeaponFrame.ImageLabel.Image = v_u_2.Metadata.ItemIcons[v45.Name] or ""
                            end
                            if not v44 then
                                local v46 = v24.Marketplace["Main Weapon"].Equipped.Value
                                local v47 = v46 == "Default" and "Bat" or v46
                                if v24.Backpack:FindFirstChild(v47) then
                                    local v48 = v24.Backpack[v47]
                                    v23.Frame.WeaponFrame.Visible = true
                                    v26.Visible = true
                                    v26.Size = UDim2.new(v48.Uses.Value / v48.MaxUses.Value, v26.Size.X.Offset, v26.Size.Y.Scale, v26.Size.Y.Offset)
                                    v26.BackgroundColor3 = Color3.fromHSV(v26.Size.X.Scale * 0.33, 1, 1)
                                    v23.Frame.WeaponFrame.ImageLabel.Image = v_u_2.Metadata.ItemIcons[v48.Name] or ""
                                elseif v24.Backpack:FindFirstChild("Bottle") then
                                    local v49 = v24.Backpack.Bottle
                                    v23.Frame.WeaponFrame.Visible = true
                                    v26.Visible = true
                                    v26.Size = UDim2.new(v49.Uses.Value / v49.MaxUses.Value, v26.Size.X.Offset, v26.Size.Y.Scale, v26.Size.Y.Offset)
                                    v26.BackgroundColor3 = Color3.fromHSV(v26.Size.X.Scale * 0.33, 1, 1)
                                    v23.Frame.WeaponFrame.ImageLabel.Image = v_u_2.Metadata.ItemIcons[v49.Name] or ""
                                else
                                    for _, v50 in v24.Backpack:GetChildren() do
                                        if table.find(v28, v50.Name) or (v50.Name == v47 or not (v50:FindFirstChild("Uses") and v50:FindFirstChild("MaxUses"))) then
                                            continue
                                        end
                                        v23.Frame.WeaponFrame.Visible = true
                                        v26.Visible = true
                                        v26.Size = UDim2.new(v50.Uses.Value / v50.MaxUses.Value, v26.Size.X.Offset, v26.Size.Y.Scale, v26.Size.Y.Offset)
                                        v26.BackgroundColor3 = Color3.fromHSV(v26.Size.X.Scale * 0.33, 1, 1)
                                        v23.Frame.WeaponFrame.ImageLabel.Image = v_u_2.Metadata.ItemIcons[v50.Name] or ""
                                    end
                                end
                            end
                            v23.Frame.Position = UDim2.new(0, v42 - v23.Frame.AbsoluteSize.X, 0, v43)
                        else
                            v23.Frame.Visible = false
                        end
                    elseif v19.Value == 3 then
                        if v_u_5:DistanceFromCharacter(v25:GetPivot().Position) < 45 then
                            v23.Frame.Visible = true
                            v26.Visible = true
                            v27.Visible = false
                            local v51 = false
                            local v52 = v25:FindFirstChildWhichIsA("Tool")
                            v23.Frame.WeaponFrame.Visible = v25:FindFirstChildWhichIsA("Tool")
                            if v25:FindFirstChildWhichIsA("Tool") then
                                if v52:FindFirstChild("Uses") and (v52:FindFirstChild("MaxUses") and not table.find(v28, v52.Name)) then
                                    v26.Visible = true
                                    v26.Size = UDim2.new(v52.Uses.Value / v52.MaxUses.Value, v26.Size.X.Offset, v26.Size.Y.Scale, v26.Size.Y.Offset)
                                    v26.BackgroundColor3 = Color3.fromHSV(v26.Size.X.Scale * 0.33, 1, 1)
                                    v51 = true
                                else
                                    v23.Frame.WeaponFrame.Visible = false
                                end
                                v23.Frame.WeaponFrame.ImageLabel.Image = v_u_2.Metadata.ItemIcons[v52.Name] or ""
                            end
                            if not v51 then
                                local v53 = v24.Marketplace["Main Weapon"].Equipped.Value
                                local v54 = v53 == "Default" and "Bat" or v53
                                if v24.Backpack:FindFirstChild(v54) then
                                    local v55 = v24.Backpack[v54]
                                    v23.Frame.WeaponFrame.Visible = true
                                    v26.Visible = true
                                    v26.Size = UDim2.new(v55.Uses.Value / v55.MaxUses.Value, v26.Size.X.Offset, v26.Size.Y.Scale, v26.Size.Y.Offset)
                                    v26.BackgroundColor3 = Color3.fromHSV(v26.Size.X.Scale * 0.33, 1, 1)
                                    v23.Frame.WeaponFrame.ImageLabel.Image = v_u_2.Metadata.ItemIcons[v55.Name] or ""
                                elseif v24.Backpack:FindFirstChild("Bottle") then
                                    local v56 = v24.Backpack.Bottle
                                    v23.Frame.WeaponFrame.Visible = true
                                    v26.Visible = true
                                    v26.Size = UDim2.new(v56.Uses.Value / v56.MaxUses.Value, v26.Size.X.Offset, v26.Size.Y.Scale, v26.Size.Y.Offset)
                                    v26.BackgroundColor3 = Color3.fromHSV(v26.Size.X.Scale * 0.33, 1, 1)
                                    v23.Frame.WeaponFrame.ImageLabel.Image = v_u_2.Metadata.ItemIcons[v56.Name] or ""
                                else
                                    for _, v57 in v24.Backpack:GetChildren() do
                                        if table.find(v28, v57.Name) or (v57.Name == v54 or not (v57:FindFirstChild("Uses") and v57:FindFirstChild("MaxUses"))) then
                                            continue
                                        end
                                        v23.Frame.WeaponFrame.Visible = true
                                        v26.Visible = true
                                        v26.Size = UDim2.new(v57.Uses.Value / v57.MaxUses.Value, v26.Size.X.Offset, v26.Size.Y.Scale, v26.Size.Y.Offset)
                                        v26.BackgroundColor3 = Color3.fromHSV(v26.Size.X.Scale * 0.33, 1, 1)
                                        v23.Frame.WeaponFrame.ImageLabel.Image = v_u_2.Metadata.ItemIcons[v57.Name] or ""
                                    end
                                end
                            end
                            if v52 and table.find(v28, v52.Name) then
                                v27.Visible = true
                                v27.Durability.Visible = true
                                v27.Durability.Size = UDim2.new(v52.Uses.Value / v52.MaxUses.Value, v27.Durability.Size.X.Offset, v27.Durability.Size.Y.Scale, v27.Durability.Size.Y.Offset)
                                v27.Durability.BackgroundColor3 = Color3.fromHSV(v27.Durability.Size.X.Scale * 0.33, 1, 1)
                                v23.Frame.KnifeFrame.ImageLabel.Image = v_u_2.Metadata.ItemIcons[v52.Name] or ""
                            else
                                local v58 = v24.Backpack:FindFirstChild("Knife")
                                if not v58 then
                                    for _, v59 in v24.Backpack:GetChildren() do
                                        if not table.find(v28, v59.Name) then
                                            continue
                                        end
                                        v58 = v59
                                    end
                                end
                                if v58 then
                                    v27.Visible = true
                                    v27.Durability.Visible = true
                                    v27.Durability.Size = UDim2.new(v58.Uses.Value / v58.MaxUses.Value, v27.Durability.Size.X.Offset, v27.Durability.Size.Y.Scale, v27.Durability.Size.Y.Offset)
                                    v27.Durability.BackgroundColor3 = Color3.fromHSV(v27.Durability.Size.X.Scale * 0.33, 1, 1)
                                    v23.Frame.KnifeFrame.ImageLabel.Image = v_u_2.Metadata.ItemIcons[v58.Name] or ""
                                end
                            end
                            local v60 = v23.Frame
                            local v61 = v25:GetPivot().Position
                            local v62, v63 = workspace.CurrentCamera:WorldToScreenPoint(v61)
                            local _ = workspace.CurrentCamera.ViewportSize
                            local v64 = v60.AbsoluteSize
                            local _ = v62.X
                            local _ = v62.Y
                            local v65 = v62.X - v64.X / 2
                            local v66 = v62.Y - v64.Y / 2
                            v23.Frame.Visible = v63
                            v23.Frame.Position = UDim2.new(0, v65 - v23.Frame.AbsoluteSize.X, 0, v66)
                        else
                            v23.Frame.Visible = false
                        end
                    else
                        v_u_18[v_u_21.Name].Frame.Visible = false
                    end
                else
                    v_u_18[v_u_21.Name].Frame.Visible = false
                end
            end
            if p_u_16.SeekerGui and p_u_16.hl then
                local v_u_67 = p_u_16.SeekerGui:WaitForChild("MainFrame"):WaitForChild("EQFrame")
                if not v_u_67.Visible then
                    return
                end
                if not v_u_17 then
                    v_u_17 = v_u_67.Position.Y.Scale
                end
                if p_u_16.TargetName and (game.Players:FindFirstChild(p_u_16.TargetName.Value) and v19.Value < 3) then
                    local v68 = game.Players[p_u_16.TargetName.Value]
                    if v_u_3:playerHasHRP(v68) then
                        p_u_16.hl.Parent = v68.Character
                    else
                        p_u_16.hl.Parent = nil
                    end
                else
                    p_u_16.hl.Parent = nil
                end
                if v20:GetAttribute("Tier" .. v19.Value + 1 .. "Max") then
                    local v69 = v_u_67.EQ
                    local v70 = v_u_67.EQ.Size
                    local v71 = UDim2.new
                    local v72 = v20.Value / v20:GetAttribute("Tier" .. v19.Value + 1 .. "Max")
                    v69.Size = v70:Lerp(v71(math.min(v72, 1), 0, 1, 0), 0.1)
                elseif v19.Value == 3 then
                    v_u_67.EQ.Size = v_u_67.EQ.Size:Lerp(UDim2.new(1, 0, 1, 0), 0.1)
                end
                if v19.Value == 1 then
                    v_u_67.TierLabel.Text = "TIER I"
                elseif v19.Value == 2 then
                    v_u_67.TierLabel.Text = "TIER II"
                elseif v19.Value == 3 then
                    v_u_67.TierLabel.Text = "TIER III"
                else
                    v_u_67.TierLabel.Text = ""
                end
                if v_u_5.PlayerGui:FindFirstChild("SmileSignGui") and (v_u_5.PlayerGui.SmileSignGui.Enabled and v_u_17) then
                    v_u_67.Position = v_u_67.Position:Lerp(UDim2.new(v_u_67.Position.X.Scale, v_u_67.Position.X.Offset, v_u_17, v_u_67.Position.Y.Offset), 0.5)
                elseif v_u_17 then
                    v_u_67.Position = v_u_67.Position:Lerp(UDim2.new(v_u_67.Position.X.Scale, v_u_67.Position.X.Offset, 0.83, v_u_67.Position.Y.Offset), 0.5)
                end
                p_u_16.m:GiveTask(v_u_5:WaitForChild("PlayerGui").ChildRemoved:Connect(function(p73)
                    -- upvalues: (copy) v_u_67, (ref) v_u_17
                    if p73.Name == "SmileSignGui" then
                        v_u_67.Position = v_u_67.Position:Lerp(UDim2.new(v_u_67.Position.X.Scale, v_u_67.Position.X.Offset, v_u_17, 0), 0.5)
                    end
                end))
            end
            if not v19 or (not v20 or v19.Value == 3) then
                p_u_16.SeekerGui.MainFrame.EQFrame.Visible = false
            end
        end
    end))
end
return v_u_1
