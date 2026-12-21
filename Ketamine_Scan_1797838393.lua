local v_u_1 = {}
function linearLevelAlgorithm() -- name: linearLevelAlgorithm
    local v2 = {}
    for v3 = 0, 999 do
        v2[v3] = v3 * 100 + 20
    end
    v2[1] = 40
    v2[2] = 160
    return v2
end
v_u_1.Criteria = linearLevelAlgorithm()
function v_u_1.getLevelData(_, p4) -- name: getLevelData
    -- upvalues: (copy) v_u_1
    if p4 <= 999 then
        return v_u_1.Criteria[p4]
    else
        return v_u_1.Criteria[999]
    end
end
return v_u_1
