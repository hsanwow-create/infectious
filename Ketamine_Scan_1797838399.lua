local v_u_1 = require("./graph").get_scope
return function(p2) -- name: untrack
    -- upvalues: (copy) v_u_1
    local v3 = v_u_1()
    if not v3 then
        return p2()
    end
    local v4 = v3.effect
    v3.effect = false
    local v5 = debug.traceback
    local v6, v7 = xpcall(p2, v5)
    v3.effect = v4
    if not v6 then
        error(v7, 0)
    end
    return v7
end
