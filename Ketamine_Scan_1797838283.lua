local v_u_1 = {}
local function v_u_6(p2, p3) -- name: timeout
    -- upvalues: (copy) v_u_1
    local v4 = {
        ["t"] = nil,
        ["fn"] = nil,
        ["cancel"] = false,
        ["t"] = p2,
        ["fn"] = p3
    }
    local v5 = v_u_1
    table.insert(v5, v4)
    return v4
end
local function v_u_10(p7) -- name: update_timeouts
    -- upvalues: (copy) v_u_1
    for v8 = #v_u_1, 1, -1 do
        local v9 = v_u_1[v8]
        v9.t = v9.t - p7
        if not v9.cancel and v9.t > 0 then
            continue
        end
        v_u_1[v8] = v_u_1[#v_u_1]
        v_u_1[#v_u_1] = nil
        if v9.cancel then
            continue
        end
        v9.fn()
    end
end
return function()
    -- upvalues: (copy) v_u_6, (copy) v_u_10
    return v_u_6, v_u_10
end
