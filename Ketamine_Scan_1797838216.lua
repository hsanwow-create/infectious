local v_u_1 = game and typeof or require("../test/mock").typeof
local v2 = require("./graph")
local v_u_3 = v2.get_scope
local v_u_4 = v2.push_cleanup
local function v_u_6(p_u_5) -- name: helper
    -- upvalues: (copy) v_u_1
    return v_u_1(p_u_5) == "RBXScriptConnection" and function()
        -- upvalues: (copy) p_u_5
        p_u_5:Disconnect()
    end or (type(p_u_5) == "thread" and function()
        -- upvalues: (copy) p_u_5
        task.cancel(p_u_5)
    end or (v_u_1(p_u_5) == "Instance" and function()
        -- upvalues: (copy) p_u_5
        p_u_5:Destroy()
    end or (p_u_5.destroy and function()
        -- upvalues: (copy) p_u_5
        p_u_5:destroy()
    end or (p_u_5.disconnect and function()
        -- upvalues: (copy) p_u_5
        p_u_5:disconnect()
    end or (p_u_5.Destroy and function()
        -- upvalues: (copy) p_u_5
        p_u_5:Destroy()
    end or (p_u_5.Disconnect and function()
        -- upvalues: (copy) p_u_5
        p_u_5:Disconnect()
    end or error("cannot cleanup given object")))))))
end
return function(p7) -- name: cleanup
    -- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_6
    local v8 = v_u_3()
    if not v8 then
        error("cannot cleanup outside a stable or reactive scope")
    end
    assert(v8)
    if type(p7) == "function" then
        v_u_4(v8, p7)
    else
        v_u_4(v8, (v_u_6(p7)))
    end
end
