function split(p1) -- name: split
    table.sort(p1, function(p2, p3)
        return p2 < p3
    end)
    local v4 = #p1
    local v5 = {}
    local v6 = {}
    if v4 / 2 % 1 == 0 then
        for v7 = 1, v4 / 2 do
            v5[v7] = p1[v7]
        end
        for v8 = v4 / 2 + 1, #p1 do
            v6[v8 - v4 / 2] = p1[v8]
        end
        return v5, v6
    end
    local v9 = v4 / 2
    for v10 = 1, math.floor(v9) do
        v5[v10] = p1[v10]
    end
    local v11 = v4 / 2 + 1
    for v12 = math.ceil(v11), #p1 do
        local v13 = v4 / 2
        v6[v12 - math.ceil(v13)] = p1[v12]
    end
    return v5, v6
end
function dupe(p14) -- name: dupe
    local v15 = {}
    for _, v16 in pairs(p14) do
        if table.find(v15, v16) then
            continue
        end
        table.insert(v15, v16)
    end
    return v15
end
function add0(p17) -- name: add0
    if p17 >= 10 then
        return p17
    end
    local v18 = "0" .. p17
    return tostring(v18)
end
local v_u_337 = {
    ["flip"] = function(p19) -- name: flip
        local v20 = p19 == nil and 0.5 or p19
        if typeof(v20) == "number" then
            return Random.new():NextNumber() < v20
        else
            return warn("Make sure parameter 1 is a number from 0 to 1")
        end
    end,
    ["sd"] = function(p_u_21, p22) -- name: sd
        if typeof(p_u_21) == "table" then
            if typeof(p22) == "boolean" or p22 == nil then
                if p22 == nil then
                    p22 = false
                end
                local v_u_23 = 0
                local function v25()
                    -- upvalues: (copy) p_u_21, (ref) v_u_23
                    for _, v24 in pairs(p_u_21) do
                        v_u_23 = v_u_23 + v24
                    end
                end
                pcall(v25)
                if v_u_23 then
                    local v26 = v_u_23 / #p_u_21
                    local v27 = 0
                    for _, v28 in pairs(p_u_21) do
                        v27 = v27 + (v28 - v26) ^ 2
                    end
                    if p22 then
                        local v29 = v27 / #p_u_21
                        return math.sqrt(v29)
                    else
                        local v30 = v27 / (#p_u_21 - 1)
                        return math.sqrt(v30)
                    end
                else
                    return warn("Make sure all values in the table are numbers")
                end
            else
                return warn("Make sure parameter 2 is set to nil or a boolean")
            end
        else
            return warn("Make sure parameter 1 is a table")
        end
    end,
    ["min"] = function(p_u_31) -- name: min
        if typeof(p_u_31) == "table" then
            if pcall(function()
                -- upvalues: (copy) p_u_31
                table.sort(p_u_31, function(p32, p33)
                    return p32 < p33
                end)
            end) then
                return p_u_31[1]
            else
                return warn("Make sure all values in the table are numbers")
            end
        else
            return warn("Make sure parameter 1 is a table")
        end
    end,
    ["median"] = function(p_u_34) -- name: median
        if typeof(p_u_34) == "table" then
            if pcall(function()
                -- upvalues: (copy) p_u_34
                table.sort(p_u_34, function(p35, p36)
                    return p35 < p36
                end)
            end) then
                local v37 = #p_u_34 / 2 + 0.5
                if v37 % 1 == 0 then
                    return p_u_34[v37]
                else
                    return (p_u_34[v37 - 0.5] + p_u_34[v37 + 0.5]) / 2
                end
            else
                return warn("Make sure all values in the table are numbers")
            end
        else
            return warn("Make sure parameter 1 is a table")
        end
    end,
    ["q1"] = function(p_u_38) -- name: q1
        -- upvalues: (copy) v_u_337
        if typeof(p_u_38) ~= "table" then
            return warn("Make sure parameter 1 is a table")
        end
        if not pcall(function()
            -- upvalues: (copy) p_u_38
            table.sort(p_u_38, function(p39, p40)
                return p39 < p40
            end)
        end) then
            return warn("Make sure all values in the table are numbers")
        end
        local v41, _ = split(p_u_38)
        return v_u_337.median(v41)
    end,
    ["q3"] = function(p_u_42) -- name: q3
        -- upvalues: (copy) v_u_337
        if typeof(p_u_42) ~= "table" then
            return warn("Make sure parameter 1 is a table")
        end
        if not pcall(function()
            -- upvalues: (copy) p_u_42
            table.sort(p_u_42, function(p43, p44)
                return p43 < p44
            end)
        end) then
            return warn("Make sure all values in the table are numbers")
        end
        local _, v45 = split(p_u_42)
        return v_u_337.median(v45)
    end,
    ["max"] = function(p_u_46) -- name: max
        if typeof(p_u_46) == "table" then
            if pcall(function()
                -- upvalues: (copy) p_u_46
                table.sort(p_u_46, function(p47, p48)
                    return p48 < p47
                end)
            end) then
                return p_u_46[1]
            else
                return warn("Make sure all values in the table are numbers")
            end
        else
            return warn("Make sure parameter 1 is a table")
        end
    end,
    ["iqr"] = function(p_u_49) -- name: iqr
        -- upvalues: (copy) v_u_337
        if typeof(p_u_49) == "table" then
            if pcall(function()
                -- upvalues: (copy) p_u_49
                table.sort(p_u_49, function(p50, p51)
                    return p50 < p51
                end)
            end) then
                return v_u_337.q3(p_u_49) - v_u_337.q1(p_u_49)
            else
                return warn("Make sure all values in the table are numbers")
            end
        else
            return warn("Make sure parameter 1 is a table")
        end
    end,
    ["range"] = function(p_u_52) -- name: range
        -- upvalues: (copy) v_u_337
        if typeof(p_u_52) == "table" then
            if pcall(function()
                -- upvalues: (copy) p_u_52
                table.sort(p_u_52, function(p53, p54)
                    return p53 < p54
                end)
            end) then
                return v_u_337.max(p_u_52) - v_u_337.min(p_u_52)
            else
                return warn("Make sure all values in the table are numbers")
            end
        else
            return warn("Make sure parameter 1 is a table")
        end
    end,
    ["mode"] = function(p_u_55) -- name: mode
        if typeof(p_u_55) ~= "table" then
            return warn("Make sure parameter 1 is a table")
        end
        local v_u_56 = {}
        if not pcall(function()
            -- upvalues: (copy) p_u_55, (copy) v_u_56
            for _, v57 in pairs(p_u_55) do
                if v_u_56[tostring(v57)] == nil then
                    v_u_56[tostring(v57)] = 1
                else
                    local v58 = v_u_56
                    local v59 = tostring(v57)
                    v58[v59] = v58[v59] + 1
                end
            end
        end) then
            return warn("Make sure all values in the table are numbers")
        end
        table.sort(v_u_56, function(p60, p61)
            return p61 < p60
        end)
        local v62 = {
            { nil },
            0
        }
        for v63, v64 in pairs(v_u_56) do
            v62 = v62[2] < v64 and {
                { v63 },
                v64
            } or v62
            if v64 ~= v62[2] then
                continue
            end
            local v65 = v62[1]
            table.insert(v65, v63)
        end
        return dupe(v62[1])
    end,
    ["mad"] = function(p_u_66) -- name: mad
        if typeof(p_u_66) ~= "table" then
            return warn("Make sure parameter 1 is a table")
        end
        local v_u_67 = 0
        local function v69()
            -- upvalues: (copy) p_u_66, (ref) v_u_67
            for _, v68 in pairs(p_u_66) do
                v_u_67 = v_u_67 + v68 / #p_u_66
            end
        end
        if not pcall(v69) then
            return warn("Make sure all values in the table are numbers")
        end
        local v70 = v_u_67
        local v71 = 0
        for v72 = 1, #p_u_66 do
            local v73 = p_u_66[v72] - v70
            v71 = v71 + math.abs(v73)
        end
        return v71 / #p_u_66
    end,
    ["avg"] = function(p_u_74) -- name: avg
        if typeof(p_u_74) == "table" then
            local v_u_75 = 0
            local function v77()
                -- upvalues: (copy) p_u_74, (ref) v_u_75
                for _, v76 in pairs(p_u_74) do
                    v_u_75 = v_u_75 + v76 / #p_u_74
                end
            end
            if pcall(v77) then
                return v_u_75
            else
                return warn("Make sure all values in the table are numbers")
            end
        else
            return warn("Make sure parameter 1 is a table")
        end
    end,
    ["zscore"] = function(p78, p79) -- name: zscore
        -- upvalues: (copy) v_u_337
        if p79 == nil then
            p79 = false
        end
        if typeof(p78) ~= "table" then
            return warn("Make sure parameter 1 is a table")
        end
        if typeof(p79) ~= "boolean" and p79 ~= nil then
            return warn("Make sure parameter 2 is set to nil or a boolean")
        end
        local v80 = v_u_337.sd(p78, p79)
        local v81 = v_u_337.avg(p78)
        local v82 = {}
        for _, v83 in pairs(p78) do
            v82[tostring(v83)] = (v83 - v81) / v80
        end
        return v82
    end,
    ["linreg"] = function(...) -- name: linreg
        -- upvalues: (copy) v_u_337
        local v84 = table.pack(...)
        local v85 = v84[#v84]
        local v86
        if typeof(v85) == "boolean" then
            v86 = v84[#v84]
            table.remove(v84, #v84)
        else
            v86 = true
        end
        local v87 = {}
        local v88 = {}
        for v89, v90 in pairs(v84) do
            if not tonumber(v89) or v89 == "n" then
                continue
            end
            local v91 = v90[1]
            table.insert(v87, v91)
            local v92 = v90[2]
            table.insert(v88, v92)
        end
        local v93 = 0
        for v94 = 1, #v87 do
            v93 = v93 + (v87[v94] - v_u_337.avg(v87)) * (v88[v94] - v_u_337.avg(v88))
        end
        local v95 = 0
        local v96 = 0
        for v97 = 1, #v87 do
            v95 = v95 + (v87[v97] - v_u_337.avg(v87)) ^ 2
        end
        for v98 = 1, #v87 do
            v96 = v96 + (v88[v98] - v_u_337.avg(v88)) ^ 2
        end
        local v99 = v95 * v96
        local v100 = math.abs(v99)
        local v101 = v93 / math.sqrt(v100)
        local v_u_102 = v101 * (v_u_337.sd(v88) / v_u_337.sd(v87))
        local v_u_103 = v_u_337.avg(v88) - v_u_102 * v_u_337.avg(v87)
        if v86 then
            return function(p104)
                -- upvalues: (copy) v_u_102, (copy) v_u_103
                return v_u_102 * p104 + v_u_103
            end, v101
        else
            return v_u_102, v_u_103, v101
        end
    end,
    ["gcd"] = function(p105, p106) -- name: gcd
        -- upvalues: (copy) v_u_337
        if typeof(p105) == "number" or typeof(p106) == "number" then
            if typeof(p105) == "number" then
                if typeof(p106) == "number" then
                    local v107 = math.min(p105, p106)
                    local v108 = math.max(v107, p106)
                    local v109 = v108 / v107
                    local v110 = v108 - v107 * math.floor(v109)
                    if v110 == 0 then
                        return v107
                    else
                        return v_u_337.gcd(v110, v107)
                    end
                else
                    return warn("Make sure parameter 2 is a number")
                end
            else
                return warn("Make sure parameter 1 is a number")
            end
        else
            return warn("Make sure parameter 1 and 2 are both numbers")
        end
    end,
    ["lcm"] = function(p111, p112) -- name: lcm
        -- upvalues: (copy) v_u_337
        if typeof(p111) ~= "number" and typeof(p112) ~= "number" then
            return warn("Make sure parameter 1 and 2 are both numbers")
        end
        if typeof(p111) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if typeof(p112) ~= "number" then
            return warn("Make sure parameter 2 is a number")
        end
        local v113 = p111 * p112
        return math.abs(v113) / v_u_337.gcd(p111, p112)
    end,
    ["floor"] = function(p114, p115) -- name: floor
        local v116 = p115 == nil and 0 or p115
        if typeof(p114) ~= "number" and typeof(v116) ~= "number" then
            return warn("Make sure parameter 1 and 2 are both numbers")
        end
        if typeof(p114) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if typeof(v116) ~= "number" then
            return warn("Make sure parameter 2 is a number")
        end
        local v117 = p114 * 10 ^ v116
        return math.floor(v117) / 10 ^ v116
    end,
    ["round"] = function(p118, p119) -- name: round
        local v120 = p119 == nil and 0 or p119
        if typeof(p118) ~= "number" and typeof(v120) ~= "number" then
            return warn("Make sure parameter 1 and 2 are both numbers")
        end
        if typeof(p118) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if typeof(v120) ~= "number" then
            return warn("Make sure parameter 2 is a number")
        end
        local v121 = p118 * 10 ^ v120
        return math.round(v121) / 10 ^ v120
    end,
    ["ceil"] = function(p122, p123) -- name: ceil
        local v124 = p123 == nil and 0 or p123
        if typeof(p122) ~= "number" and typeof(v124) ~= "number" then
            return warn("Make sure parameter 1 and 2 are both numbers")
        end
        if typeof(p122) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if typeof(v124) ~= "number" then
            return warn("Make sure parameter 2 is a number")
        end
        local v125 = p122 * 10 ^ v124
        return math.ceil(v125) / 10 ^ v124
    end,
    ["factors"] = function(p126) -- name: factors
        if typeof(p126) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        local v127 = {}
        for v128 = 1, p126 ^ 0.5 do
            if p126 % v128 ~= 0 then
                continue
            end
            table.insert(v127, v128)
            local v129 = p126 / v128
            table.insert(v127, v129)
        end
        table.sort(v127, function(p130, p131)
            return p130 < p131
        end)
        return dupe(v127)
    end,
    ["iteration"] = function(p132, p133, p134) -- name: iteration
        local v135 = Index
        if typeof(v135) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if typeof(p133) ~= "number" then
            return warn("Make sure parameter 2 is a number")
        end
        if p133 % 1 ~= 0 then
            return warn("Make sure parameter 2 is an integer")
        end
        if typeof(p134) ~= "function" then
            return warn("Make sure parameter 3 is a function")
        end
        for _ = 1, p133 do
            p132 = p134(p132)
        end
        local v136 = p132 * 1000000000000
        return math.round(v136) / 1000000000000
    end,
    ["nthroot"] = function(p137, p138) -- name: nthroot
        if typeof(p137) == "number" then
            if typeof(p138) == "number" then
                return p137 ^ (1 / p138)
            else
                return warn("Make sure parameter 2 is a number")
            end
        else
            return warn("Make sure parameter 1 is a number")
        end
    end,
    ["fibonacci"] = function(p139) -- name: fibonacci
        if typeof(p139) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if p139 % 1 ~= 0 then
            return warn("Make sure parameter 1 is an integer")
        end
        local v140 = (1.618033988749895 ^ p139 - (-0.6180339887498949) ^ p139) / 2.23606797749979
        return math.round(v140)
    end,
    ["lucas"] = function(p141) -- name: lucas
        if typeof(p141) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if p141 % 1 ~= 0 then
            return warn("Make sure parameter 1 is an integer")
        end
        local v142 = (1.618033988749895 ^ p141 - (-0.6180339887498949) ^ p141) / 2.23606797749979 + (1.618033988749895 ^ (p141 - 2) - (-0.6180339887498949) ^ (p141 - 2)) / 2.23606797749979
        return math.round(v142)
    end,
    ["digitadd"] = function(p143) -- name: digitadd
        if typeof(p143) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if p143 % 1 ~= 0 then
            return warn("Make sure parameter 1 is an integer")
        end
        local v144 = string.split(p143, "")
        local v145 = 0
        for _, v146 in pairs(v144) do
            v145 = v145 + v146
        end
        return v145
    end,
    ["digitmul"] = function(p147) -- name: digitmul
        if typeof(p147) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if p147 % 1 ~= 0 then
            return warn("Make sure parameter 1 is an integer")
        end
        local v148 = string.split(p147, "")
        local v149 = 1
        for _, v150 in pairs(v148) do
            v149 = v149 * v150
        end
        return v149
    end,
    ["digitrev"] = function(p151) -- name: digitrev
        if typeof(p151) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if p151 % 1 ~= 0 then
            return warn("Make sure parameter 1 is an integer")
        end
        local v152 = string.split(tostring(p151), "")
        local v153 = {}
        for v154, v155 in pairs(v152) do
            v153[#v152 - v154 + 1] = v155
        end
        local v156 = table.concat
        return tonumber(v156(v153, ""))
    end,
    ["toComma"] = function(p157) -- name: toComma
        if typeof(p157) == "number" then
            local v158
            if p157 < 0 then
                p157 = math.abs(p157)
                v158 = true
            else
                v158 = false
            end
            local v159 = string.split(p157, "")
            local v160 = math.log10(p157)
            local v161 = math.floor(v160) + 1
            local v162 = ""
            for v163, v164 in pairs(v159) do
                if (v161 - v163) % 3 == 0 and v161 - v163 ~= 0 then
                    v162 = v162 .. v164 .. ","
                else
                    v162 = v162 .. v164
                end
            end
            if v158 then
                return "-" .. v162
            else
                return v162
            end
        else
            return warn("Make sure parameter 1 is a number")
        end
    end,
    ["fromComma"] = function(p165) -- name: fromComma
        if typeof(p165) == "string" then
            return string.gsub(p165, ",", "")
        else
            return warn("Make sure parameter 1 is a string")
        end
    end,
    ["toKMBT"] = function(p166, p167) -- name: toKMBT
        if typeof(p166) == "number" then
            if p166 < 1000 and p166 > -1000 then
                return p166
            else
                local v168
                if p166 < 0 then
                    p166 = math.abs(p166)
                    v168 = true
                else
                    v168 = false
                end
                local v169 = p167 == nil and 15 or p167
                local v170 = math.log10(p166)
                local v171 = math.floor(v170) + 1
                local v172 = (v171 - 1) / 3
                local v173 = ({
                    "",
                    "K",
                    "M",
                    "B",
                    "T",
                    "Qa",
                    "Qi",
                    "Sx",
                    "Sp",
                    "Oc",
                    "No",
                    "Dc",
                    "Udc",
                    "Ddc",
                    "Tdc"
                })[math.floor(v172) + 1]
                if v168 then
                    local v174 = (v171 - 1) / 3
                    local v175 = p166 / 10 ^ (math.floor(v174) * 3) * 10 ^ v169
                    return "-" .. math.floor(v175) / 10 ^ v169 .. v173
                else
                    local v176 = (v171 - 1) / 3
                    local v177 = p166 / 10 ^ (math.floor(v176) * 3) * 10 ^ v169
                    return math.floor(v177) / 10 ^ v169 .. v173
                end
            end
        else
            return warn("Make sure parameter 1 is a number")
        end
    end,
    ["fromKMBT"] = function(p178) -- name: fromKMBT
        if typeof(p178) ~= "string" then
            return warn("Make sure parameter 1 is a string")
        end
        if tonumber(p178) then
            return p178
        end
        local v179 = string.split(p178, "")[string.find(p178, "%a")]
        local v180 = 10 ^ ((table.find({
            "",
            "K",
            "M",
            "B",
            "T",
            "Qa",
            "Qi",
            "Sx",
            "Sp",
            "Oc",
            "No",
            "Dc",
            "Udc",
            "Ddc",
            "Tdc"
        }, v179) - 1) * 3)
        if not neg then
            return string.split(p178, v179)[1] * v180
        end
        local v181 = "-" .. string.split(p178, v179)[1] * v180
        return tonumber(v181)
    end,
    ["toScientific"] = function(p182, p183) -- name: toScientific
        if typeof(p182) == "number" then
            if typeof(p183) == "number" or p183 == nil then
                local v184
                if p182 < 0 then
                    p182 = math.abs(p182)
                    v184 = true
                else
                    v184 = false
                end
                local v185 = p183 == nil and 10 or p183
                local v186 = math.log(p182, v185)
                local v187 = math.floor(v186)
                local v188 = p182 / v185 ^ v187
                if v184 then
                    return -v188 .. " * " .. v185 .. "^" .. v187
                else
                    return v188 .. " * " .. v185 .. "^" .. v187
                end
            else
                return warn("Make sure parameter 2 is a number or nil")
            end
        else
            return warn("Make sure parameter 1 is a number")
        end
    end,
    ["fromScientific"] = function(p189) -- name: fromScientific
        if typeof(p189) ~= "string" then
            return warn("Make sure parameter 1 is a string")
        end
        local v190 = string.split(p189, "*")[1]
        local v191 = tonumber(v190)
        local v192 = string.split(string.split(p189, "*")[2], "^")[1]
        local v193 = tonumber(v192)
        local v194 = string.split(string.split(p189, "*")[2], "^")[2]
        return v191 * v193 ^ tonumber(v194)
    end,
    ["toNumeral"] = function(p195) -- name: toNumeral
        if typeof(p195) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        local v196 = {
            { 1000, "M" },
            { 900, "CM" },
            { 500, "D" },
            { 400, "CD" },
            { 100, "C" },
            { 90, "XC" },
            { 50, "L" },
            { 40, "XL" },
            { 10, "X" },
            { 9, "IX" },
            { 5, "V" },
            { 4, "IV" },
            { 1, "I" }
        }
        local v197 = ""
        while p195 > 0 do
            for _, v198 in pairs(v196) do
                local v199 = v198[2]
                local v200 = v198[1]
                while v200 <= p195 do
                    v197 = v197 .. v199
                    p195 = p195 - v200
                end
            end
        end
        return v197
    end,
    ["fromNumeral"] = function(p201) -- name: fromNumeral
        if typeof(p201) ~= "string" then
            return warn("Make sure parameter 1 is a string")
        end
        local v202 = string.len(p201)
        local v203 = {
            ["M"] = 1000,
            ["D"] = 500,
            ["C"] = 100,
            ["L"] = 50,
            ["X"] = 10,
            ["V"] = 5,
            ["I"] = 1
        }
        local v204 = 1
        local v205 = 0
        for v206 in string.gmatch(tostring(p201), ".") do
            local v207 = false
            for v208, _ in pairs(v203) do
                if v206 ~= v208 then
                    continue
                end
                v207 = true
            end
            if v207 ~= false then
                break
            end
            return warn("Check if you\'re only using characters (M,D,C,L,X,V,I)")
        end
        while v204 < v202 do
            local v209 = v203[string.sub(p201, v204, v204)]
            local v210 = v204 + 1
            local v211 = v204 + 1
            local v212 = v203[string.sub(p201, v210, v211)]
            if v209 < v212 then
                v205 = v205 + (v212 - v209)
                v204 = v204 + 2
            else
                v205 = v205 + v209
                v204 = v204 + 1
            end
        end
        if v204 <= v202 then
            v205 = v205 + v203[string.sub(p201, v204, v204)]
        end
        return v205
    end,
    ["toPercent"] = function(p213, p214) -- name: toPercent
        local v215 = p214 == nil and 15 or p214
        if typeof(p213) ~= "number" and typeof(v215) ~= "number" then
            return warn("Make sure parameter 1 and 2 are both numbers")
        end
        if typeof(p213) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if typeof(v215) ~= "number" then
            return warn("Make sure parameter 2 is a number")
        end
        local v216 = p213 * 100 * 10 ^ v215
        return math.round(v216) / 10 ^ v215
    end,
    ["fromPercent"] = function(p_u_217) -- name: fromPercent
        if typeof(p_u_217) == "string" then
            local v_u_218 = nil
            local function v219()
                -- upvalues: (ref) v_u_218, (copy) p_u_217
                v_u_218 = string.split(p_u_217, "%")[1]
            end
            if pcall(v219) then
                return v_u_218 / 100
            else
                return warn("Make sure parameter 1 is in the form \"N%\"")
            end
        else
            return warn("Make sure parameter 1 is a string")
        end
    end,
    ["toFraction"] = function(p220, p221) -- name: toFraction
        if p221 == nil then
            p221 = false
        end
        if typeof(p220) ~= "number" and typeof(p221) ~= "boolean" then
            return warn("Make sure parameter 1 is a number and parameter 2 is a boolean")
        end
        if typeof(p220) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if typeof(p221) ~= "boolean" then
            return warn("Make sure parameter 2 is a boolean")
        end
        local v222, v223 = math.modf(p220)
        local v224 = 0
        local v225 = 1
        local v226 = 1
        local v227 = 1
        local v228 = nil
        local v229 = nil
        for _ = 1, 20000 do
            v228 = v224 + v225
            v229 = v226 + v227
            if v228 / v229 < v223 then
                v226 = v229
                v224 = v228
            else
                if v223 >= v228 / v229 then
                    break
                end
                v227 = v229
                v225 = v228
            end
        end
        local v230 = v228 / v229 == v223
        if p221 then
            return v222 .. " " .. v228 .. "/" .. v229, v230
        else
            return v228 + v229 * v222 .. "/" .. v229, v230
        end
    end,
    ["fromFraction"] = function(p_u_231) -- name: fromFraction
        if typeof(p_u_231) ~= "string" then
            return warn("Make sure parameter 1 is a string")
        end
        local v_u_232 = false
        local v_u_233 = nil
        local function v234()
            -- upvalues: (ref) v_u_233, (copy) p_u_231, (ref) v_u_232
            v_u_233 = string.split(p_u_231, " ")[1]
            v_u_232 = v_u_233 ~= p_u_231
            if not v_u_232 then
                v_u_233 = 0
            end
        end
        local v235 = not pcall(v234) and 0 or v_u_233
        local v_u_236 = nil
        local v_u_237 = nil
        local function v240()
            -- upvalues: (ref) v_u_236, (ref) v_u_237, (copy) p_u_231, (ref) v_u_232
            local v238 = string.split(p_u_231, "/")[1]
            local v239 = string.split(p_u_231, "/")[2]
            v_u_236 = v238
            v_u_237 = v239
            if v_u_232 then
                v_u_236 = string.split(string.split(p_u_231, "/")[1], " ")[2]
            end
        end
        if not pcall(v240) then
            return warn("Make sure parameter 1 is a string in the form of \"A B/C\" or A/B")
        end
        print(v235, v_u_236, v_u_237)
        return v235 + v_u_236 / v_u_237
    end,
    ["toTime"] = function(p241, p242) -- name: toTime
        if p242 == nil then
            p242 = false
        end
        if typeof(p241) == "number" or typeof(p242) == "boolean" then
            if typeof(p241) == "number" then
                if typeof(p242) == "boolean" then
                    local v243 = math.floor(p241)
                    local v244 = p241 - v243
                    local v245 = v244 * 60
                    local v246 = math.floor(v245)
                    local v247 = (v244 * 60 - v246) * 60
                    local v248 = math.round(v247)
                    if p242 then
                        if v243 >= 13 then
                            return add0(v243 - 12) .. ":" .. add0(v246) .. ":" .. add0(v248) .. " PM"
                        elseif v243 == 0 then
                            return 12 .. ":" .. add0(v246) .. ":" .. add0(v248) .. " AM"
                        else
                            return add0(v243) .. ":" .. add0(v246) .. ":" .. add0(v248) .. " AM"
                        end
                    else
                        return add0(v243) .. ":" .. add0(v246) .. ":" .. add0(v248)
                    end
                else
                    return warn("Make sure parameter 2 is a boolean")
                end
            else
                return warn("Make sure parameter 1 is a number from 0-24")
            end
        else
            return warn("Make sure parameter 1 is a number from 0-24 and parameter 2 is a boolean")
        end
    end,
    ["fromTime"] = function(p249) -- name: fromTime
        if typeof(p249) == "string" then
            local v250 = string.find(p249, "AM")
            local v251 = string.find(p249, "PM")
            local v252 = v250 ~= nil and "AM" or (v251 ~= nil and "PM" or nil)
            local v253 = string.split(p249, ":")[1]
            local v254 = string.split(p249, ":")[2]
            local v255 = string.split(string.split(p249, ":")[3], " ")[1]
            if v252 then
                if v252 == "AM" then
                    if tonumber(v253) == 12 then
                        return v253 - 12 + v254 / 60 + v255 / 3600
                    else
                        return v253 + v254 / 60 + v255 / 3600
                    end
                else
                    tonumber(v253)
                    if tonumber(v253) < 12 then
                        return v253 + 12 + v254 / 60 + v255 / 3600
                    else
                        return v253 + v254 / 60 + v255 / 3600
                    end
                end
            else
                return v253 + v254 / 60 + v255 / 3600
            end
        else
            return warn("Make sure parameter 1 is a string")
        end
    end,
    ["toBase"] = function(p256, p257, p258) -- name: toBase
        if typeof(p257) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if typeof(p258) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        local v259 = string.upper(p256)
        local function v270(p260, p261) -- name: baseToDecimal
            local v262 = string.split(tostring(p260), "")
            for v263, v264 in pairs(v262) do
                if tonumber(v264) == nil then
                    local v265 = string.split("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", "")
                    print(table.find(v265, v264) - 1)
                    v262[v263] = table.find(v265, v264) - 1
                else
                    local v266 = string.split("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ", "")
                    print(table.find(v266, v264) - 1)
                    v262[v263] = table.find(v266, v264) - 1
                end
            end
            local v267 = 0
            for v268, v269 in pairs(v262) do
                v267 = v267 + v269 * p261 ^ (#v262 - v268)
            end
            return v267
        end
        if p258 ~= 10 then
            v259 = v270(v259, p258)
        end
        local v271 = math.floor(v259)
        if not p257 or p257 == 10 then
            return tostring(v271)
        end
        local v272 = {}
        local v273
        if v271 < 0 then
            v271 = -v271
            v273 = "-"
        else
            v273 = ""
        end
        repeat
            local v274 = v271 % p257 + 1
            local v275 = v271 / p257
            v271 = math.floor(v275)
            table.insert(v272, 1, ("0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ"):sub(v274, v274))
        until v271 == 0
        return v273 .. table.concat(v272, "")
    end,
    ["toFahrenheit"] = function(p276) -- name: toFahrenheit
        return 9 * p276 / 5 + 32
    end,
    ["toCelsius"] = function(p277) -- name: toCelsius
        return 5 * (p277 - 32) / 9
    end,
    ["vertex"] = function(p278, p279, p280) -- name: vertex
        if typeof(p278) == "number" then
            if typeof(p279) == "number" then
                if typeof(p280) == "number" then
                    return -p279 / (2 * p278), -p279 ^ 2 / (4 * p278) + p280
                else
                    return warn("Make sure parameter 3 is a number")
                end
            else
                return warn("Make sure parameter 2 is a number")
            end
        else
            return warn("Make sure parameter 1 is a number")
        end
    end,
    ["solver"] = function(p281, p282) -- name: solver
        local v283 = {}
        local v284 = p282 or 1000
        for v285 = -20, 20, 0.1 do
            table.insert(v283, v285)
        end
        for v286 = 1, v284 do
            for v287, v288 in ipairs(v283) do
                local v289 = p281(v288)
                local v290 = v288 - 0.00001 * v289 / (p281(v288 + 0.00001) - v289)
                local v291 = v290 * 100000000000000
                local v292 = math.round(v291) / 100000000000000
                if string.lower((tostring(v292))) == "nan" then
                    v290 = (1 / 0)
                elseif v286 == v284 then
                    v290 = v292
                end
                v283[v287] = v290
            end
        end
        local v293 = {}
        local v294 = {}
        for _, v295 in ipairs(v283) do
            local v296 = v295 * 10000000000000
            local v297 = math.round(v296) / 10000000000000
            if v293[v297] then
                continue
            end
            v293[v297] = true
            table.insert(v294, v297)
        end
        table.sort(v294)
        return v294
    end,
    ["lambert"] = function(p_u_298) -- name: lambert
        return (function(p299) -- name: solver
            local v300 = {}
            table.insert(v300, 1)
            for v301 = 1, 1000 do
                for v302, v303 in ipairs(v300) do
                    local v304 = p299(v303)
                    local v305 = v303 - 0.00001 * v304 / (p299(v303 + 0.00001) - v304)
                    local v306 = v305 * 100000000000000
                    local v307 = math.round(v306) / 100000000000000
                    if string.lower((tostring(v307))) == "nan" then
                        v305 = (1 / 0)
                    elseif v301 == 1000 then
                        v305 = v307
                    end
                    v300[v302] = v305
                end
            end
            local v308 = {}
            local v309 = {}
            for _, v310 in ipairs(v300) do
                local v311 = v310 * 10000000000000
                local v312 = math.round(v311) / 10000000000000
                if v308[v312] then
                    continue
                end
                v308[v312] = true
                table.insert(v309, v312)
            end
            table.sort(v309)
            return v309
        end)(function(p313)
            -- upvalues: (copy) p_u_298
            return p313 * math.exp(p313) - p_u_298
        end)[1]
    end,
    ["derivative"] = function(p314, p315) -- name: derivative
        if typeof(p314) == "number" then
            if typeof(p315) == "function" then
                return (p315(p314 + 1e-12) - p315(p314)) / 1e-12
            else
                return warn("Make sure parameter 2 is a function")
            end
        else
            return warn("Make sure parameter 1 is a number")
        end
    end,
    ["integral"] = function(p316, p317, p318) -- name: integral
        if typeof(p316) == "number" then
            if typeof(p317) == "number" then
                if typeof(p318) == "function" then
                    local v319 = 0
                    local v320
                    if p317 < 0 then
                        p317 = math.abs(p317)
                        v320 = true
                    else
                        v320 = false
                    end
                    for v321 = p316, p317, 0.00001 do
                        v319 = v319 + p318(v321) * 0.00001
                    end
                    if v320 then
                        return -v319
                    else
                        return v319
                    end
                else
                    return warn("Make sure parameter 3 is a function")
                end
            else
                return warn("Make sure parameter 2 is a number")
            end
        else
            return warn("Make sure parameter 1 is a number")
        end
    end,
    ["limit"] = function(p322, p323) -- name: limit
        if typeof(p322) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if typeof(p323) ~= "function" then
            return warn("Make sure parameter 2 is a function")
        end
        local v324 = p323(p322 + 1e-13) * 1000000000000
        return math.floor(v324) / 1000000000000
    end,
    ["summation"] = function(p325, p326, p327) -- name: summation
        local v329 = p327 == nil and function(p328)
            return p328
        end or p327
        if typeof(p325) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if typeof(p326) ~= "number" then
            return warn("Make sure parameter 2 is a number")
        end
        if typeof(v329) ~= "function" then
            return warn("Make sure parameter 3 is a function")
        end
        local v330 = 0
        for v331 = p325, p326 do
            v330 = v330 + v329(v331)
        end
        return v330
    end,
    ["product"] = function(p332, p333, p334) -- name: product
        if typeof(p332) ~= "number" then
            return warn("Make sure parameter 1 is a number")
        end
        if typeof(p333) ~= "number" then
            return warn("Make sure parameter 2 is a number")
        end
        if typeof(p334) ~= "function" then
            return warn("Make sure parameter 3 is a function")
        end
        local v335 = 0
        for v336 = p332, p333 do
            v335 = v335 * p334(v336)
        end
        return v335
    end,
    ["e"] = 2.718281828459045,
    ["phi"] = 1.618033988749895,
    ["pi"] = 3.141592653589793,
    ["tau"] = 6.283185307179586,
    ["Complex"] = {}
}
local v_u_338 = v_u_337.Complex
function v_u_338.add(...) -- name: add
    local v_u_339 = table.pack(...)
    local v340 = v_u_339[#v_u_339]
    local v341
    if typeof(v340) == "boolean" then
        v341 = v_u_339[#v_u_339]
        table.remove(v_u_339, #v_u_339)
    else
        v341 = false
    end
    local v342 = v_u_339[1]
    if typeof(v342) == "number" then
        v_u_339[1] = { v_u_339[1], 0 }
    end
    local v343 = v_u_339[2]
    if typeof(v343) == "number" then
        v_u_339[2] = { v_u_339[2], 0 }
    end
    local v344 = v_u_339[1]
    local v_u_345 = v_u_339[2]
    for v_u_346, _ in pairs(v_u_339) do
        v_u_345 = typeof(v_u_345) == "number" and { v_u_345, 0 } or v_u_345
        if v_u_346 == #v_u_339 then
            break
        end
        print(v_u_346)
        v344 = { v344[1] + v_u_345[1], v344[2] + v_u_345[2] }
        pcall(function()
            -- upvalues: (ref) v_u_345, (copy) v_u_339, (copy) v_u_346
            v_u_345 = v_u_339[v_u_346 + 2]
        end)
    end
    return not v341 and { v344[1], v344[2] } or v344[1] .. "+" .. v344[2] .. "i"
end
function v_u_338.mul(...) -- name: mul
    local v_u_347 = table.pack(...)
    local v348 = v_u_347[#v_u_347]
    local v349
    if typeof(v348) == "boolean" then
        v349 = v_u_347[#v_u_347]
        table.remove(v_u_347, #v_u_347)
    else
        v349 = false
    end
    local v350 = v_u_347[1]
    if typeof(v350) == "number" then
        v_u_347[1] = { v_u_347[1], 0 }
    end
    local v351 = v_u_347[2]
    if typeof(v351) == "number" then
        v_u_347[2] = { v_u_347[2], 0 }
    end
    local v352 = v_u_347[1]
    local v_u_353 = v_u_347[2]
    for v_u_354, _ in pairs(v_u_347) do
        v_u_353 = typeof(v_u_353) == "number" and { v_u_353, 0 } or v_u_353
        if v_u_354 == #v_u_347 then
            break
        end
        print(v_u_354)
        v352 = { v352[1] * v_u_353[1] - v352[2] * v_u_353[2], v352[1] * v_u_353[2] + v_u_353[1] * v352[2] }
        pcall(function()
            -- upvalues: (ref) v_u_353, (copy) v_u_347, (copy) v_u_354
            v_u_353 = v_u_347[v_u_354 + 2]
        end)
    end
    return not v349 and { v352[1], v352[2] } or v352[1] .. "+" .. v352[2] .. "i"
end
function v_u_338.div(p355, p356, p357) -- name: div
    if p357 == nil then
        p357 = false
    end
    local v358 = typeof(p355) == "number" and { p355, 0 } or p355
    local v359 = typeof(p356) == "number" and { p356, 0 } or p356
    if typeof(v358) ~= "table" then
        return warn("Make sure parameter 1 is a table with 2 numbers")
    end
    if typeof(v359) ~= "table" then
        return warn("Make sure parameter 2 is a table with 2 numbers")
    end
    if typeof(p357) ~= "boolean" then
        return warn("Make sure parameter 3 is a boolean or nil")
    end
    local v360 = v358[1]
    local v361 = v358[2]
    local v362 = v359[1]
    local v363 = v359[2]
    return not p357 and { (v360 * v362 + v361 * v363) / (v362 ^ 2 + v363 ^ 2), (v361 * v362 - v360 * v363) / (v362 ^ 2 + v363 ^ 2) } or (v360 * v362 + v361 * v363) / (v362 ^ 2 + v363 ^ 2) .. "+" .. (v361 * v362 - v360 * v363) / (v362 ^ 2 + v363 ^ 2) .. "i"
end
function v_u_338.toPolar(p364, p365) -- name: toPolar
    if p365 == nil then
        p365 = false
    end
    local v366 = typeof(p364) == "number" and { p364, 0 } or p364
    if typeof(v366) == "table" then
        if typeof(p365) == "boolean" then
            local v367 = v366[1] ^ 2 + v366[2] ^ 2
            local v368 = math.sqrt(v367)
            local v369 = v366[2] / v366[1]
            local v370 = math.atan(v369)
            if p365 then
                return v368 .. "e^" .. v370 .. "i"
            else
                return v368, v370
            end
        else
            return warn("Make sure parameter 2 is a boolean or nil")
        end
    else
        return warn("Make sure parameter 1 is a table with 2 numbers")
    end
end
function v_u_338.fromPolar(p371, p372, p373) -- name: fromPolar
    return not p373 and { math.cos(p372) * p371, math.sin(p372) * p371 } or math.cos(p372) * p371 .. "+" .. math.sin(p372) * p371 .. "i"
end
function v_u_338.pow(p374, p375, p376) -- name: pow
    -- upvalues: (copy) v_u_338
    local function v389(p377, p378) -- name: pow
        local v379 = p377[1] ^ 2 + p377[2] ^ 2
        local v380 = math.sqrt(v379)
        local v381 = p377[1] >= 0 and 0 or 1
        local v382 = p377[2] / p377[1]
        local v383 = math.atan(v382) + v381 * 3.141592653589793
        local v384 = v383 * p378
        local v385 = math.cos(v384) * v380 ^ p378 * 100000000000
        local v386 = math.round(v385) / 100000000000
        local v387 = v383 * p378
        local v388 = math.sin(v387) * v380 ^ p378 * 100000000000
        return { v386, math.round(v388) / 100000000000 }
    end
    if p376 == nil then
        p376 = false
    end
    local v390 = typeof(p374) == "number" and { p374, 0 } or p374
    local v391 = typeof(p375) == "number" and { p375, 0 } or p375
    if typeof(v390) ~= "table" then
        return warn("Make sure parameter 1 is a table with 2 numbers")
    end
    if typeof(v391) ~= "table" then
        return warn("Make sure parameter 2 is a table with 2 numbers")
    end
    if typeof(p376) ~= "boolean" then
        return warn("Make sure parameter 3 is a boolean or nil")
    end
    local v392 = v390[1]
    local v393 = v390[2]
    local v394 = v391[1]
    local v395 = v391[2]
    local v396 = v389({ v392, v393 }, v394)
    print(v396)
    local v397, v398 = v_u_338.toPolar(v390)
    print(v397, v398)
    local v399 = v_u_338.mul
    local v400 = {}
    local v401 = math.log(v397)
    local v402 = math.cos(v401)
    local v403 = math.log(v397)
    __set_list(v400, 1, {v402, (math.sin(v403))})
    local v404 = v399(v400, { 2.718281828459045 ^ (-v398), 0 })
    print(v404)
    local v405 = v389(v404, v395)
    print(v405)
    local v406 = v_u_338.mul(v396, v405)
    print(v406)
    local v407 = v406[1]
    local v408 = v406[2]
    return not p376 and { v407, v408 } or v407 .. "+" .. v408 .. "i"
end
function v_u_338.mandelbrot(p409, p410) -- name: mandelbrot
    -- upvalues: (copy) v_u_338
    local v411 = p410 == nil and 2 or p410
    if typeof(p409) ~= "table" then
        return warn("Make sure parameter 1 is a table with 2 numbers")
    end
    if typeof(v411) ~= "number" then
        return warn("Make sure parameter 2 is a number")
    end
    local function v415(p412, p413) -- name: pow
        -- upvalues: (ref) v_u_338
        local v414 = { 1, 0 }
        for _ = 1, p413 do
            v414 = v_u_338.mul(v414, p412)
        end
        return v414
    end
    local v416 = { 0, 0 }
    for _ = 1, 250 do
        v416 = v_u_338.add(v415(v416, v411), p409)
        if v416[1] ^ 2 + v416[2] ^ 2 <= 4 then
            continue
        end
        return false
    end
    return true
end
return v_u_337
