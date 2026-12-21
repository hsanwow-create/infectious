local v_u_1 = require("./source")
local v_u_2 = require("./derive")
local v_u_3 = require("./effect")
require("./untrack")
local v_u_4 = require("./switch")
return function(p_u_5, p_u_6, p7) -- name: show
    -- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_2, (copy) v_u_4
    local v_u_8 = v_u_1()
    v_u_3(function()
        -- upvalues: (copy) p_u_5, (copy) v_u_8
        local v9 = p_u_5()
        if v9 then
            v_u_8(v9)
        end
    end)
    return v_u_4((v_u_2(function()
        -- upvalues: (copy) p_u_5
        return p_u_5() and true or false
    end)))({
        [true] = function(p10)
            -- upvalues: (copy) p_u_6, (copy) v_u_8
            return p_u_6(v_u_8, p10)
        end,
        [false] = p7
    })
end
