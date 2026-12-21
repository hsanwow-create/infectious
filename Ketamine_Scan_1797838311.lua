local v_u_1 = require(script.Parent.Parent.Convertors)
return function(p2, p3)
    -- upvalues: (copy) v_u_1
    local v4 = p3.ClassName
    local v5 = p3[v4]
    if v5 == nil then
        return nil
    end
    local v6 = v_u_1[v4]
    if v6 then
        return v6(false, v5)
    end
    p2.throw("No converter found for value type:", v4)
    return nil
end
