local v_u_1 = script.Parent
local v_u_2 = script:WaitForChild("Cross")
if v_u_1.Name == "Fog" then
    game.Lighting:GetPropertyChangedSignal("FogEnd"):Connect(function()
        -- upvalues: (copy) v_u_2, (copy) v_u_1
        if game.Lighting.FogEnd < 100000 then
            local v3 = v_u_2:Clone()
            v3.Parent = v_u_1
            repeat
                wait()
            until game.Lighting.FogColor >= 100000
            v3:Destroy()
        end
    end)
elseif v_u_1.Name == "Dull Colors" or v_u_1.Name == "Inverted Colors" then
    game.Lighting.ChildAdded:Connect(function(p4)
        -- upvalues: (copy) v_u_2, (copy) v_u_1
        if p4:IsA("ColorCorrectionEffect") then
            local v5 = v_u_2:Clone()
            v5.Parent = v_u_1
            repeat
                wait()
            until p4 and p4.Parent == nil or p4 == nil
            v5:Destroy()
        end
    end)
end
