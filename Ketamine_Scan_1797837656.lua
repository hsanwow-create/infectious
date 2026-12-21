local v1 = game.Players.LocalPlayer
local v_u_2 = game:GetService("ReplicatedStorage"):WaitForChild("WeaponBoxes")
local v_u_3 = v1:WaitForChild("Marketplace"):WaitForChild("Main Weapon"):WaitForChild("Equipped")
local _ = script:WaitForChild("ParentValue").Value
workspace:WaitForChild("Map"):WaitForChild("HumanBase"):WaitForChild("Vendor")
local v_u_4 = workspace:WaitForChild("Map"):WaitForChild("ConstantTerrain"):WaitForChild("BatCollection")
local v_u_5 = workspace.Map.HumanBase.Vendor
local v6 = v_u_5.Rob.Configuration.Hiding
if v6.Value then
    v_u_5.BatCollection:PivotTo(v_u_5.BatCollection:GetPivot() + Vector3.new(0, 9999, 0))
end
v6.Changed:Connect(function(p7)
    -- upvalues: (copy) v_u_5
    if p7 then
        v_u_5.BatCollection:PivotTo(v_u_5.BatCollection:GetPivot() + Vector3.new(0, 9999, 0))
    else
        v_u_5.BatCollection:PivotTo(v_u_5.BatCollection:GetPivot() + Vector3.new(0, -9999, 0))
    end
end)
v_u_3.Changed:Connect(function()
    -- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_2, (copy) v_u_4
    for _, v8 in pairs(v_u_5.BatCollection:GetChildren()) do
        if not (v8.Name:match("Decor") and v8:IsA("Model")) then
            continue
        end
        v8:Destroy()
    end
    if v_u_3.Value == "Katana" then
        local v9 = v_u_2.KatanaDecor:Clone()
        v9:SetPrimaryPartCFrame(v_u_5.BatCollection:GetPrimaryPartCFrame())
        v9.Parent = v_u_5.BatCollection
    elseif v_u_3.Value == "Default" then
        local v10 = v_u_2.BatDecor:Clone()
        v10:SetPrimaryPartCFrame(v_u_5.BatCollection:GetPrimaryPartCFrame())
        v10.Parent = v_u_5.BatCollection
    elseif v_u_3.Value == "Branch" then
        local v11 = v_u_2.BranchDecor:Clone()
        v11:SetPrimaryPartCFrame(v_u_5.BatCollection:GetPrimaryPartCFrame())
        v11.Parent = v_u_5.BatCollection
    elseif v_u_3.Value == "Spear" then
        local v12 = v_u_2.SpearDecor:Clone()
        v12:SetPrimaryPartCFrame(v_u_5.BatCollection:GetPrimaryPartCFrame())
        v12.Parent = v_u_5.BatCollection
    elseif v_u_3.Value == "Packed Ice" then
        local v13 = v_u_2.PackedIceDecor:Clone()
        v13:SetPrimaryPartCFrame(v_u_5.BatCollection:GetPrimaryPartCFrame())
        v13.Parent = v_u_5.BatCollection
    elseif v_u_3.Value == "Water Jug" then
        local v14 = v_u_2.WaterJugDecor:Clone()
        v14:SetPrimaryPartCFrame(v_u_5.BatCollection:GetPrimaryPartCFrame())
        v14.Parent = v_u_5.BatCollection
    elseif v_u_3.Value == "Chain" then
        local v15 = v_u_2.ChainDecor:Clone()
        v15:SetPrimaryPartCFrame(v_u_5.BatCollection:GetPrimaryPartCFrame())
        v15.Parent = v_u_5.BatCollection
    end
    for _, v16 in pairs(v_u_4:GetChildren()) do
        if not (v16.Name:match("Decor") and v16:IsA("Model")) then
            continue
        end
        v16:Destroy()
    end
    if v_u_3.Value == "Katana" then
        local v17 = v_u_2.KatanaDecor:Clone()
        v17:SetPrimaryPartCFrame(v_u_4:GetPrimaryPartCFrame())
        v17.Parent = v_u_4
        return
    elseif v_u_3.Value == "Default" then
        local v18 = v_u_2.BatDecor:Clone()
        v18:SetPrimaryPartCFrame(v_u_4:GetPrimaryPartCFrame())
        v18.Parent = v_u_4
        return
    elseif v_u_3.Value == "Branch" then
        local v19 = v_u_2.BranchDecor:Clone()
        v19:SetPrimaryPartCFrame(v_u_4:GetPrimaryPartCFrame())
        v19.Parent = v_u_4
        return
    elseif v_u_3.Value == "Spear" then
        local v20 = v_u_2.SpearDecor:Clone()
        v20:SetPrimaryPartCFrame(v_u_4:GetPrimaryPartCFrame())
        v20.Parent = v_u_4
        return
    elseif v_u_3.Value == "Packed Ice" then
        local v21 = v_u_2.PackedIceDecor:Clone()
        v21:SetPrimaryPartCFrame(v_u_4:GetPrimaryPartCFrame())
        v21.Parent = v_u_4
        return
    elseif v_u_3.Value == "Water Jug" then
        local v22 = v_u_2.WaterJugDecor:Clone()
        v22:SetPrimaryPartCFrame(v_u_4:GetPrimaryPartCFrame())
        v22.Parent = v_u_4
    elseif v_u_3.Value == "Chain" then
        local v23 = v_u_2.ChainDecor:Clone()
        v23:SetPrimaryPartCFrame(v_u_4:GetPrimaryPartCFrame())
        v23.Parent = v_u_4
    end
end)
local v_u_24 = v_u_4.HitBox
v_u_24:GetPropertyChangedSignal("CFrame"):Connect(function()
    -- upvalues: (copy) v_u_4, (copy) v_u_24
    if v_u_4:FindFirstChildWhichIsA("Model").PrimaryPart ~= nil then
        v_u_4:FindFirstChildWhichIsA("Model"):SetPrimaryPartCFrame(v_u_24.CFrame)
    end
end)
