local v_u_1 = string.char
local v_u_2 = type
local _ = select
local v_u_3 = string.sub
local v_u_4 = table.concat
local v_u_5 = {}
local v_u_6 = {}
for v7 = 0, 255 do
    local v8 = v_u_1(v7)
    local v9 = v_u_1(v7, 0)
    v_u_5[v8] = v9
    v_u_6[v9] = v8
end
return {
    ["compress"] = function(p10) -- name: compress
        -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_5, (copy) v_u_1, (copy) v_u_4
        if v_u_2(p10) == "string" then
            local v11 = #p10
            if v11 <= 1 then
                return "u" .. p10
            else
                local v12 = ""
                local v13 = {}
                local v14 = 1
                local v15 = { "c" }
                local v16 = 2
                local v17 = 1
                local v18 = 0
                for v19 = 1, v11 do
                    local v20 = v_u_3(p10, v19, v19)
                    local v21 = v12 .. v20
                    if v_u_5[v21] or v13[v21] then
                        v12 = v21
                    else
                        local v22 = v_u_5[v12] or v13[v12]
                        if not v22 then
                            return nil, "algorithm error, could not fetch word"
                        end
                        v15[v16] = v22
                        v17 = v17 + #v22
                        v16 = v16 + 1
                        if v11 <= v17 then
                            return "u" .. p10
                        end
                        if v18 >= 256 then
                            v18 = 0
                            v14 = v14 + 1
                            if v14 >= 256 then
                                v14 = 1
                                v13 = {}
                            end
                        end
                        v13[v21] = v_u_1(v18, v14)
                        v18 = v18 + 1
                        v12 = v20
                    end
                end
                v15[v16] = v_u_5[v12] or v13[v12]
                local v23 = v17 + #v15[v16]
                local _ = v16 + 1
                if v11 <= v23 then
                    return "u" .. p10
                else
                    return v_u_4(v15)
                end
            end
        else
            return nil, "string expected, got " .. v_u_2(p10)
        end
    end,
    ["decompress"] = function(p24) -- name: decompress
        -- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_6, (copy) v_u_1, (copy) v_u_4
        if v_u_2(p24) ~= "string" then
            return nil, "string expected, got " .. v_u_2(p24)
        end
        if #p24 < 1 then
            return nil, "invalid input - not a compressed string"
        end
        local v25 = v_u_3(p24, 1, 1)
        if v25 == "u" then
            return v_u_3(p24, 2)
        end
        if v25 ~= "c" then
            return nil, "invalid input - not a compressed string"
        end
        local v26 = v_u_3(p24, 2)
        local v27 = #v26
        if v27 < 2 then
            return nil, "invalid input - not a compressed string"
        end
        local v28 = {}
        local v29 = {}
        local v30 = 1
        local v31 = v_u_3(v26, 1, 2)
        v29[v30] = v_u_6[v31] or v28[v31]
        local v32 = v30 + 1
        local v33 = 0
        local v34 = 1
        for v35 = 3, v27, 2 do
            local v36 = v_u_3(v26, v35, v35 + 1)
            local v37 = v_u_6[v31] or v28[v31]
            if not v37 then
                return nil, "could not find last from dict. Invalid input?"
            end
            local v38 = v_u_6[v36] or v28[v36]
            if v38 then
                v29[v32] = v38
                v32 = v32 + 1
                local v39 = v37 .. v_u_3(v38, 1, 1)
                if v33 >= 256 then
                    v33 = 0
                    v34 = v34 + 1
                    if v34 >= 256 then
                        v34 = 1
                        v28 = {}
                    end
                end
                v28[v_u_1(v33, v34)] = v39
                v33 = v33 + 1
            else
                local v40 = v37 .. v_u_3(v37, 1, 1)
                v29[v32] = v40
                v32 = v32 + 1
                if v33 >= 256 then
                    v33 = 0
                    v34 = v34 + 1
                    if v34 >= 256 then
                        v34 = 1
                        v28 = {}
                    end
                end
                v28[v_u_1(v33, v34)] = v40
                v33 = v33 + 1
            end
            v31 = v36
        end
        return v_u_4(v29)
    end
}
