local v_u_1 = require("./flags")
local v_u_2 = require("./graph")
return function(p3) -- name: batch
    -- upvalues: (copy) v_u_1, (copy) v_u_2
    local v4 = v_u_1.batch
    local v5
    if v4 then
        v5 = nil
    else
        v_u_1.batch = true
        v5 = v_u_2.get_update_queue_length()
    end
    local v6 = debug.traceback
    local v7, v8 = xpcall(p3, v6)
    if not v4 then
        v_u_1.batch = false
        v_u_2.flush_update_queue(v5)
    end
    if not v7 then
        error(("error occured while batching updates: %*"):format(v8), 0)
    end
end
