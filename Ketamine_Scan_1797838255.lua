local v1 = require("./graph")
local v_u_2 = v1.create_node
local v_u_3 = v1.push_scope
local v_u_4 = v1.pop_scope
local v_u_5 = v1.destroy
local v_u_6 = v1.get_scope
return function(p7) -- name: branch
    -- upvalues: (copy) v_u_6, (copy) v_u_2, (copy) v_u_5, (copy) v_u_3, (copy) v_u_4
    local v8 = v_u_6()
    if not v8 then
        error("cannot use branch() outside a stable or reactive scope", 0)
    end
    local v9 = v8.owner
    if not v9 or v9.effect then
        error("current scope is not owned by a stable scope", 0)
    end
    local v_u_10 = v_u_2(v9, false, false)
    local function v11()
        -- upvalues: (ref) v_u_5, (copy) v_u_10
        v_u_5(v_u_10)
    end
    v_u_3(v_u_10)
    local v12 = debug.traceback
    local v13, v14 = xpcall(p7, v12)
    v_u_4()
    if not v13 then
        v_u_5(v_u_10)
        error(("error while running branch():\n\n%*"):format(v14), 0)
    end
    return v11, v14
end
