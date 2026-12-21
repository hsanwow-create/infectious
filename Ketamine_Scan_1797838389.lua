local v_u_1 = require("./action")()
local v_u_2 = require("./cleanup")
return function(p_u_3, p_u_4) -- name: changed
    -- upvalues: (copy) v_u_1, (copy) v_u_2
    return v_u_1(function(p_u_5)
        -- upvalues: (copy) p_u_3, (copy) p_u_4, (ref) v_u_2
        local v_u_6 = p_u_5:GetPropertyChangedSignal(p_u_3):Connect(function()
            -- upvalues: (ref) p_u_4, (copy) p_u_5, (ref) p_u_3
            p_u_4(p_u_5[p_u_3])
        end)
        v_u_2(function()
            -- upvalues: (copy) v_u_6
            v_u_6:Disconnect()
        end)
        p_u_4(p_u_5[p_u_3])
    end)
end
