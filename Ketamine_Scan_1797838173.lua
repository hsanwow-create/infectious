local v1 = require("./graph")
local v_u_2 = v1.create_source_node
local v_u_3 = v1.push_scope_as_child_of
local v_u_4 = v1.update_descendants
return function(p5) -- name: source
    -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4
    local v_u_6 = v_u_2(p5)
    return function(...) -- name: update_source
        -- upvalues: (ref) v_u_3, (copy) v_u_6, (ref) v_u_4
        if select("#", ...) == 0 then
            v_u_3(v_u_6)
            return v_u_6.cache
        end
        local v7 = ...
        if v_u_6.cache == v7 and (type(v7) ~= "table" or table.isfrozen(v7)) then
            return v7
        end
        v_u_6.cache = v7
        v_u_4(v_u_6)
        return v7
    end
end
