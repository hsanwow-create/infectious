local v1 = require("./graph")
local v_u_2 = v1.create_node
local v_u_3 = v1.push_scope
local v_u_4 = v1.pop_scope
local v_u_5 = v1.destroy
local v_u_6 = {}
return function(p7) -- name: root
    -- upvalues: (copy) v_u_2, (copy) v_u_6, (copy) v_u_5, (copy) v_u_3, (copy) v_u_4
    local v_u_8 = v_u_2(false, false, false)
    v_u_6[v_u_8] = true
    local function v9()
        -- upvalues: (ref) v_u_6, (copy) v_u_8, (ref) v_u_5
        if not v_u_6[v_u_8] then
            error("root already destroyed")
        end
        v_u_6[v_u_8] = nil
        v_u_5(v_u_8)
    end
    v_u_3(v_u_8)
    local v10 = {}
    local v11 = debug.traceback
    __set_list(v10, 1, {xpcall(p7, v11, v9)})
    v_u_4()
    if not v10[1] then
        if not v_u_6[v_u_8] then
            error("root already destroyed")
        end
        v_u_6[v_u_8] = nil
        v_u_5(v_u_8)
        error(("error while running root():\n\n%*"):format(v10[2]), 0)
    end
    return v9, unpack(v10, 2)
end
