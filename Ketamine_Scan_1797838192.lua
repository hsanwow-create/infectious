local v_u_1 = require(script.Parent.Parent.Convertors)
local v_u_2 = require(script.Parent.Parent.Binary)
return function(_, p3)
    -- upvalues: (copy) v_u_2, (copy) v_u_1
    local v4 = v_u_2.describe("StoreType", "Value")
    local v5 = typeof(p3)
    local v6 = v_u_1[v5]
    if v6 then
        local v7 = v6(true, p3)
        if v7 == nil then
            return nil
        else
            return v4 .. v_u_2.describe("DataType", v5) .. v_u_2.describe("Value", v7)
        end
    else
        return nil
    end
end
