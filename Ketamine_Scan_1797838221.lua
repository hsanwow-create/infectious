local v_u_1 = require(script.Parent.Instance)
local function v_u_6(p2, p3)
    local v4 = string.split(p2, "\28")
    for _, v5 in ipairs(v4) do
        if v5 == "" then
            continue
        end
        p3 = p3:FindFirstChild(v5)
        if p3 then
            continue
        end
        return nil
    end
    return p3
end
return function(p7, p8)
    -- upvalues: (copy) v_u_1, (copy) v_u_6
    local v9 = {}
    local v10 = p8.Root[1]
    if not v10 then
        p7.throw("Decoded root contains no instances")
        return nil
    end
    local v11 = v_u_1(p7, v10[2], nil, v9, 1)
    for v12, v13 in ipairs(p8.Root) do
        if v12 == 1 then
            continue
        end
        local v14 = v_u_1(p7, v13[2], v11, v9)
        local v15 = v_u_6(v13[1], v11)
        if v15 then
            v14.Parent = v15
        else
            p7.throw("No parent found for:", v14.ClassName, v14.Name, "Root:", v13[1])
            v14:Destroy()
        end
    end
    for _, v16 in ipairs(v9) do
        v16()
    end
    return v11
end
