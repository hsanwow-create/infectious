local v1 = require("./graph")
local v_u_2 = v1.create_node
local v_u_3 = v1.push_scope_as_child_of
local v_u_4 = v1.assert_stable_scope
local v_u_5 = v1.evaluate_node
return function(p6) -- name: derive
    -- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_5, (copy) v_u_3
    local v_u_7 = v_u_2(v_u_4(), p6, false)
    v_u_5(v_u_7)
    return function()
        -- upvalues: (ref) v_u_3, (copy) v_u_7
        v_u_3(v_u_7)
        return v_u_7.cache
    end
end
