return {
    ["getPhysicsAssembliesCount"] = function(_, p1) -- name: getPhysicsAssembliesCount
        local v_u_2 = {}
        local function v6(p3) -- name: processDescendants
            -- upvalues: (copy) v_u_2
            for _, v4 in pairs(p3:GetDescendants()) do
                if not v4:IsA("BasePart") then
                    continue
                end
                local v5 = v4:GetRootPart()
                if not v5 or v_u_2[v5] then
                    continue
                end
                v_u_2[v5] = true
            end
        end
        if not p1.Parent then
            warn("Blocks not found in workspace")
            return 0
        end
        v6(p1)
        local v7 = 0
        for _ in pairs(v_u_2) do
            v7 = v7 + 1
        end
        return v7
    end
}
