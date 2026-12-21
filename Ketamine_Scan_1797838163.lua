local v_u_1 = require("./branch")
local v_u_2 = require("./source")
local v_u_3 = require("./effect")
local v_u_4 = require("./timeout")()
local function v_u_25(p_u_5, p_u_6) -- name: switch_map
    -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_1
    local v_u_7 = {}
    local v_u_8 = v_u_2(nil)
    local function v_u_13() -- name: update_output
        -- upvalues: (copy) v_u_7, (copy) v_u_8
        local v9 = {}
        for _, v10 in v_u_7 do
            local v11 = v10.object
            table.insert(v9, v11)
        end
        local v12 = v_u_8
        if not v9[2] then
            if v9[1] then
                v9 = v9[1]
            else
                v9 = nil
            end
        end
        v12(v9)
    end
    v_u_3(function()
        -- upvalues: (copy) p_u_5, (copy) v_u_7, (ref) v_u_4, (copy) v_u_13, (copy) p_u_6, (ref) v_u_2, (ref) v_u_1
        local v14 = p_u_5()
        for v_u_15, v_u_16 in v_u_7 do
            if v_u_15 == v14 then
                continue
            end
            v_u_16.present(false)
            if v_u_16.delay == 0 then
                v_u_16.destroy()
                v_u_7[v_u_15] = nil
            else
                if v_u_16.timeout ~= nil then
                    continue
                end
                v_u_16.timeout = v_u_4(v_u_16.delay, function()
                    -- upvalues: (copy) v_u_16, (ref) v_u_7, (copy) v_u_15, (ref) v_u_13
                    v_u_16.destroy()
                    v_u_7[v_u_15] = nil
                    v_u_13()
                end)
            end
        end
        if v14 ~= nil then
            local v17 = v_u_7[v14]
            if v17 then
                v17.present(true)
                if v17.timeout then
                    v17.timeout.cancel = true
                    v17.timeout = nil
                end
            else
                local v_u_18 = p_u_6[v14]
                if v_u_18 ~= nil then
                    if type(v_u_18) ~= "function" then
                        error("map must map a value to a function", 0)
                    end
                    local v_u_19 = v_u_2(false)
                    local v_u_20 = nil
                    local v23, v24 = v_u_1(function()
                        -- upvalues: (copy) v_u_18, (copy) v_u_19, (ref) v_u_20
                        local v21, v22 = v_u_18(v_u_19)
                        v_u_20 = v22
                        return v21
                    end)
                    v_u_19(true)
                    v_u_7[v14] = {
                        ["destroy"] = nil,
                        ["object"] = nil,
                        ["delay"] = nil,
                        ["present"] = nil,
                        ["timeout"] = nil,
                        ["destroy"] = v23,
                        ["object"] = v24,
                        ["delay"] = v_u_20 or 0,
                        ["present"] = v_u_19
                    }
                end
            end
        end
        v_u_13()
    end)
    return v_u_8
end
return function(p_u_26) -- name: switch
    -- upvalues: (copy) v_u_25
    return function(p27)
        -- upvalues: (ref) v_u_25, (copy) p_u_26
        return v_u_25(p_u_26, p27)
    end
end
