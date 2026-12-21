local v_u_1 = game:GetService("CollectionService")
local v_u_2 = 0
local v_u_3 = Instance.new("Folder")
v_u_3.Name = "ScriptStorage"
v_u_3.Parent = script.Parent
game:GetService("RunService").Stepped:Connect(function(_, p4)
    -- upvalues: (ref) v_u_2, (copy) v_u_1, (copy) v_u_3
    v_u_2 = v_u_2 - p4
    if v_u_2 < 0 then
        local v5 = {}
        for _, v6 in pairs(v_u_1:GetTagged("BackAndForth")) do
            table.insert(v5, v6)
        end
        for _, v7 in pairs(v5) do
            if not v7:IsA("LocalScript") or (v7:FindFirstChild("ParentValue") or (v7.Parent:IsA("Script") or game.Players:GetPlayerFromCharacter(v7.Parent))) then
                continue
            end
            local v8 = Instance.new("ObjectValue")
            v8.Name = "ParentValue"
            v8.Value = v7.Parent
            v8.Parent = v7
            v_u_1:AddTag(v7.Parent, v7.Parent.Name)
            v7.Parent = v_u_3
            v7.Disabled = false
        end
        v_u_2 = 0.5
    end
end)
