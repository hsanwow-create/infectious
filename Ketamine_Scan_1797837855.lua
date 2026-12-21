local v_u_1 = {
    ["Path"] = true,
    ["Points"] = true,
    ["Closed"] = true,
    ["Samples"] = true,
    ["SamplesPerSegment"] = true
}
local v_u_2 = UDim.new(1, 0)
local v_u_3 = Vector2.zero
local v_u_4 = {}
v_u_4.__index = v_u_4
local function v_u_7(p5) -- name: vectorFromAny
    -- upvalues: (copy) v_u_3
    local v6 = typeof(p5)
    if v6 == "Vector2" then
        return p5
    elseif v6 == "UDim2" then
        return Vector2.new(p5.X.Scale, p5.Y.Scale)
    elseif v6 == "table" then
        return Vector2.new(p5.X or p5.x or (p5[1] or 0), p5.Y or p5.y or (p5[2] or 0))
    else
        return v_u_3
    end
end
local function v_u_9(p8) -- name: vectorToVector2
    return Vector2.new(p8.x, p8.y)
end
local function v_u_11(p10) -- name: pointFromAny
    -- upvalues: (copy) v_u_7, (copy) v_u_3
    return (typeof(p10) == "Vector2" or typeof(p10) == "UDim2") and {
        ["Position"] = v_u_7(p10),
        ["LeftTangent"] = v_u_3,
        ["RightTangent"] = v_u_3
    } or {
        ["Position"] = v_u_7(p10.Position or (p10.position or p10.Point or (p10.point or p10[1]))),
        ["LeftTangent"] = v_u_7(p10.LeftTangent or (p10.leftTangent or p10.InTangent or (p10.inTangent or p10[2]))),
        ["RightTangent"] = v_u_7(p10.RightTangent or (p10.rightTangent or p10.OutTangent or (p10.outTangent or p10[3])))
    }
end
local function v_u_51(p12, p13, p14) -- name: samplePath
    local v15 = #p12
    local v16 = {}
    local v17 = {}
    local v18 = {}
    local v19 = {}
    local v20 = p14 or 24
    local v21 = 0
    for v22 = 1, v15 do
        local v23 = p12[v22]
        local v24 = {}
        local v25 = v23.Position
        local v26 = v25.X
        local v27 = v25.Y
        v24.Position = vector.create(v26, v27)
        local v28 = v23.LeftTangent
        local v29 = v28.X
        local v30 = v28.Y
        v24.LeftTangent = vector.create(v29, v30)
        local v31 = v23.RightTangent
        local v32 = v31.X
        local v33 = v31.Y
        v24.RightTangent = vector.create(v32, v33)
        v16[v22] = v24
    end
    v17[1] = v16[1].Position
    v18[1] = 0
    local v34 = 1
    local v35
    if p13 then
        v35 = v15
    else
        v35 = v15 - 1
    end
    for v36 = v34, v35 do
        local v37 = v16[v36]
        local v38 = v16[v36 % v15 + 1]
        local v39 = v37.Position
        local v40 = v37.Position + v37.RightTangent
        local v41 = v38.Position + v38.LeftTangent
        local v42 = v38.Position
        v19[v36] = {
            ["P0"] = v39,
            ["P1"] = v40,
            ["P2"] = v41,
            ["P3"] = v42
        }
        local v43 = v39
        for v44 = 1, v20 do
            local v45 = v44 / v20
            local v46 = 1 - v45
            local v47 = v46 ^ 2
            local v48 = v45 ^ 2
            local v49 = v39 * (v47 * v46) + v40 * (v47 * 3 * v45) + v41 * (v46 * 3 * v48) + v42 * (v48 * v45)
            local v50 = v49 - v43
            v21 = v21 + vector.magnitude(v50)
            v17[#v17 + 1] = v49
            v18[#v18 + 1] = v21
            v43 = v49
        end
    end
    return {
        ["Points"] = v16,
        ["Closed"] = p13,
        ["Polyline"] = v17,
        ["Cumulative"] = v18,
        ["Segments"] = v19,
        ["SamplesPerSegment"] = v20,
        ["Length"] = v21
    }
end
local function v_u_59(p52, p53) -- name: findCumulativeIndex
    local v54 = #p52
    local v55 = v54
    local v56 = 2
    while v56 <= v54 do
        local v57 = (v56 + v54) / 2
        local v58 = math.floor(v57)
        if p53 <= p52[v58] then
            v54 = v58 - 1
        else
            v56 = v58 + 1
            v58 = v55
        end
        v55 = v58
    end
    return v55
end
local function v_u_72(p60, p61) -- name: pointAtDistance
    -- upvalues: (copy) v_u_59
    local v62 = p60.Length
    if v62 <= 0 then
        return p60.Polyline[1] or Vector3.new(0, 0, 0)
    end
    local v63
    if p60.Closed then
        v63 = p61 % v62
    else
        v63 = math.clamp(p61, 0, v62)
    end
    local v64 = p60.Cumulative
    local v65 = p60.Polyline
    local v66 = v_u_59(v64, v63)
    local v67 = v64[v66 - 1]
    local v68 = v64[v66] - v67
    local v69 = v68 <= 0 and 0 or (v63 - v67) / v68
    local v70 = v65[v66 - 1]
    local v71 = v65[v66]
    return vector.lerp(v70, v71, v69)
end
local function v_u_89(p73, p74) -- name: segmentTimeAtDistance
    -- upvalues: (copy) v_u_59
    local v75 = p73.Length
    local v76 = #p73.Segments
    if v76 <= 0 then
        return 1, 0
    elseif p74 <= 0 then
        return 1, 0
    elseif v75 <= p74 then
        return v76, 1
    else
        local v77 = p73.Cumulative
        local v78 = v_u_59(v77, p74)
        local v79 = p73.SamplesPerSegment
        local v80 = v78 - 1
        local v81 = (v80 - 1) / v79
        local v82 = math.floor(v81) + 1
        local v83 = (v80 - 1) % v79 + 1
        local v84 = v77[v78 - 1]
        local v85 = v77[v78] - v84
        local v86 = v85 <= 0 and 0 or (p74 - v84) / v85
        local v87 = (v83 - 1) / v79
        local v88 = v87 + (v83 / v79 - v87) * v86
        if v88 <= 0.00001 then
            return v82, 0
        else
            return v82, v88 >= 0.99999 and 1 or v88
        end
    end
end
local function v_u_102(p90, p91) -- name: splitCubic
    local v92 = p90.P0
    local v93 = p90.P1
    local v94 = p90.P2
    local v95 = p90.P3
    local v96 = vector.lerp(v92, v93, p91)
    local v97 = vector.lerp(v93, v94, p91)
    local v98 = vector.lerp(v94, v95, p91)
    local v99 = vector.lerp(v96, v97, p91)
    local v100 = vector.lerp(v97, v98, p91)
    local v101 = vector.lerp(v99, v100, p91)
    return {
        ["P0"] = v92,
        ["P1"] = v96,
        ["P2"] = v99,
        ["P3"] = v101
    }, {
        ["P0"] = v101,
        ["P1"] = v100,
        ["P2"] = v98,
        ["P3"] = v95
    }
end
local function v_u_117(p103, p104, p105) -- name: sliceCubic
    -- upvalues: (copy) v_u_102
    local v106 = math.clamp(p104, 0, 1)
    local v107 = math.clamp(p105, 0, 1)
    if v106 <= 0 and v107 >= 1 then
        return p103
    end
    if v107 > v106 then
        if v107 < 1 then
            p103 = v_u_102(p103, v107)
        elseif v106 <= 0 then
            return p103
        end
        local _, v108 = v_u_102(p103, v106 / v107)
        return v108
    end
    local v109 = p103.P0
    local v110 = p103.P1
    local v111 = p103.P2
    local v112 = p103.P3
    local v113 = 1 - v106
    local v114 = v113 ^ 2
    local v115 = v106 ^ 2
    local v116 = v109 * (v114 * v113) + v110 * (v114 * 3 * v106) + v111 * (v113 * 3 * v115) + v112 * (v115 * v106)
    return {
        ["P0"] = v116,
        ["P1"] = v116,
        ["P2"] = v116,
        ["P3"] = v116
    }
end
local function v_u_120(p118, p119) -- name: appendCubic
    if #p118 == 0 then
        p118[1] = {
            ["Position"] = nil,
            ["LeftTangent"] = Vector3.new(0, 0, 0),
            ["RightTangent"] = nil,
            ["Position"] = p119.P0,
            ["RightTangent"] = p119.P1 - p119.P0
        }
    else
        p118[#p118].RightTangent = p119.P1 - p119.P0
    end
    p118[#p118 + 1] = {
        ["Position"] = nil,
        ["LeftTangent"] = nil,
        ["RightTangent"] = Vector3.new(0, 0, 0),
        ["Position"] = p119.P3,
        ["LeftTangent"] = p119.P2 - p119.P3
    }
end
local function v_u_127(p121, p122) -- name: appendCurvePoints
    if #p122 == 0 then
        return
    elseif #p121 == 0 then
        for v123 = 1, #p122 do
            local v124 = p122[v123]
            p121[v123] = {
                ["Position"] = v124.Position,
                ["LeftTangent"] = v124.LeftTangent,
                ["RightTangent"] = v124.RightTangent
            }
        end
    else
        p121[#p121].RightTangent = p122[1].RightTangent
        for v125 = 2, #p122 do
            local v126 = p122[v125]
            p121[#p121 + 1] = {
                ["Position"] = v126.Position,
                ["LeftTangent"] = v126.LeftTangent,
                ["RightTangent"] = v126.RightTangent
            }
        end
    end
end
local function v_u_133(p128) -- name: reverseCurvePoints
    local v129 = #p128
    local v130 = {}
    for v131 = 1, v129 do
        local v132 = p128[v129 - v131 + 1]
        v130[v131] = {
            ["Position"] = v132.Position,
            ["LeftTangent"] = -v132.RightTangent,
            ["RightTangent"] = -v132.LeftTangent
        }
    end
    return v130
end
local function v_u_153(p134, p135, p136) -- name: curveRange
    -- upvalues: (copy) v_u_89, (copy) v_u_120, (copy) v_u_117, (copy) v_u_72
    local v137 = {}
    if p134.Length <= 0 then
        local v138 = p134.Polyline[1] or Vector3.new(0, 0, 0)
        return {
            {
                ["Position"] = nil,
                ["LeftTangent"] = Vector3.new(0, 0, 0),
                ["RightTangent"] = Vector3.new(0, 0, 0),
                ["Position"] = v138
            },
            {
                ["Position"] = nil,
                ["LeftTangent"] = Vector3.new(0, 0, 0),
                ["RightTangent"] = Vector3.new(0, 0, 0),
                ["Position"] = v138
            }
        }
    end
    local v139 = p134.Length
    local v140 = math.clamp(p135, 0, v139)
    local v141 = p134.Length
    local v142 = math.clamp(p136, 0, v141)
    if v142 >= v140 then
        local v143 = v140
        v140 = v142
        v142 = v143
    end
    local v144, v145 = v_u_89(p134, v142)
    local v146, v147 = v_u_89(p134, v140)
    for v148 = v144, v146 do
        local v149 = p134.Segments[v148]
        local v150 = v148 ~= v144 and 0 or v145
        local v151 = v148 ~= v146 and 1 or v147
        if v151 - v150 <= 0.00001 then
            continue
        end
        v_u_120(v137, (v_u_117(v149, v150, v151)))
    end
    if #v137 < 2 then
        local v152 = v_u_72(p134, v142)
        v137 = {
            {
                ["Position"] = nil,
                ["LeftTangent"] = Vector3.new(0, 0, 0),
                ["RightTangent"] = Vector3.new(0, 0, 0),
                ["Position"] = v152
            },
            {
                ["Position"] = nil,
                ["LeftTangent"] = Vector3.new(0, 0, 0),
                ["RightTangent"] = Vector3.new(0, 0, 0),
                ["Position"] = v152
            }
        }
    end
    return v137
end
local function v_u_174(p154, p155, p156) -- name: visibleCurve
    -- upvalues: (copy) v_u_72, (copy) v_u_133, (copy) v_u_153, (copy) v_u_127
    local v157 = math.abs(p155)
    if v157 <= 0 or p154.Length <= 0 then
        local v158
        if p154.Closed then
            local v159 = v_u_72
            local v160 = p156 % 1
            if v160 < 0 then
                v160 = v160 + 1
            end
            v158 = v159(p154, v160 * p154.Length)
        else
            v158 = v_u_72(p154, (p156 < 0 and 0 or (p156 > 1 and 1 or p156)) * p154.Length)
        end
        return {
            {
                ["Position"] = nil,
                ["LeftTangent"] = Vector3.new(0, 0, 0),
                ["RightTangent"] = Vector3.new(0, 0, 0),
                ["Position"] = v158
            },
            {
                ["Position"] = nil,
                ["LeftTangent"] = Vector3.new(0, 0, 0),
                ["RightTangent"] = Vector3.new(0, 0, 0),
                ["Position"] = v158
            }
        }, false
    else
        local v161 = p155 < 0
        if p154.Closed and v157 >= 1 then
            local v162 = p156 % 1
            if v162 < 0 then
                v162 = v162 + 1
            end
            if v162 == 0 then
                local v163
                if v161 then
                    v163 = v_u_133(p154.Points)
                else
                    v163 = p154.Points
                end
                return v163, true
            end
        end
        if p154.Closed then
            local v164 = p156 % 1
            if v164 < 0 then
                v164 = v164 + 1
            end
            local v165 = v164 * p154.Length
            local v166 = (v157 < 0 and 0 or (v157 > 1 and 1 or v157)) * p154.Length
            if v161 then
                local v167 = v165 - v166
                if v167 >= 0 then
                    return v_u_133((v_u_153(p154, v167, v165))), false
                end
                local v168 = {}
                v_u_127(v168, (v_u_133((v_u_153(p154, 0, v165)))))
                v_u_127(v168, (v_u_133((v_u_153(p154, p154.Length + v167, p154.Length)))))
                return v168, false
            else
                local v169 = v165 + v166
                if v169 <= p154.Length then
                    return v_u_153(p154, v165, v169), false
                end
                local v170 = {}
                v_u_127(v170, (v_u_153(p154, v165, p154.Length)))
                v_u_127(v170, (v_u_153(p154, 0, v169 % p154.Length)))
                return v170, false
            end
        else
            local v171 = (p156 < 0 and 0 or (p156 > 1 and 1 or p156)) * p154.Length
            if not v161 then
                p155 = v157
            end
            local v172 = p156 + p155
            local v173 = (v172 < 0 and 0 or (v172 > 1 and 1 or v172)) * p154.Length
            if v161 then
                if v173 <= 0 and p154.Length <= v171 then
                    return v_u_133(p154.Points), false
                else
                    return v_u_133((v_u_153(p154, v173, v171))), false
                end
            elseif v171 <= 0 and p154.Length <= v173 then
                return p154.Points, false
            else
                return v_u_153(p154, v171, v173), false
            end
        end
    end
end
local function v_u_197(p175, p176, p177) -- name: visiblePolyline
    -- upvalues: (copy) v_u_72
    local v178 = math.abs(p176)
    local v179 = p176 < 0 and -1 or 1
    local v180 = #p175.Polyline
    local v181 = math.max(v180, 2) * (v178 < 0 and 0 or (v178 > 1 and 1 or v178))
    local v182 = math.ceil(v181)
    local v183 = math.max(2, v182)
    local v184 = {}
    if v178 <= 0 or p175.Length <= 0 then
        local v185
        if p175.Closed then
            local v186 = v_u_72
            local v187 = p177 % 1
            if v187 < 0 then
                v187 = v187 + 1
            end
            v185 = v186(p175, v187 * p175.Length)
        else
            v185 = v_u_72(p175, (p177 < 0 and 0 or (p177 > 1 and 1 or p177)) * p175.Length)
        end
        return { v185, v185 }, false
    end
    local v188 = p175.Closed
    if v188 then
        if v178 >= 1 then
            local v189 = p177 % 1
            if v189 < 0 then
                v189 = v189 + 1
            end
            v188 = v189 == 0
        else
            v188 = false
        end
    end
    if v188 then
        for v190 = 1, #p175.Polyline do
            v184[v190] = p175.Polyline[v190]
        end
        return v184, true
    end
    local v191 = v178 < 0 and 0 or (v178 > 1 and 1 or v178)
    for v192 = 1, v183 do
        local v193 = p177 + v191 * (v183 <= 1 and 0 or (v192 - 1) / (v183 - 1)) * v179
        local v194
        if p175.Closed then
            local v195 = v_u_72
            local v196 = v193 % 1
            if v196 < 0 then
                v196 = v196 + 1
            end
            v194 = v195(p175, v196 * p175.Length)
        else
            v194 = v_u_72(p175, (v193 < 0 and 0 or (v193 > 1 and 1 or v193)) * p175.Length)
        end
        v184[v192] = v194
    end
    return v184, false
end
local function v_u_204(p198, p199) -- name: downsample
    local v200 = #p198
    if v200 <= p199 then
        return p198
    end
    local v201 = {}
    for v202 = 1, p199 do
        local v203 = (v202 - 1) / (p199 - 1) * (v200 - 1)
        v201[v202] = p198[math.floor(v203) + 1]
    end
    return v201
end
local function v_u_206(p205) -- name: makeBezierControlPoint
    return Path2DControlPoint.new(UDim2.fromScale(p205.Position.x, p205.Position.y), UDim2.fromScale(p205.LeftTangent.x, p205.LeftTangent.y), UDim2.fromScale(p205.RightTangent.x, p205.RightTangent.y))
end
local function v_u_217(p207, p208, p209) -- name: basisPixels
    local v210 = p209 or "ContainerMin"
    if v210 == "ViewportMin" or (v210 == "ViewportX" or v210 == "ViewportY") then
        local v211 = p208.ViewportSize or p207.AbsoluteSize
        if v210 == "ViewportX" then
            return v211.X
        end
        if v210 == "ViewportY" then
            return v211.Y
        end
        local v212 = v211.X
        local v213 = v211.Y
        return math.min(v212, v213)
    else
        local v214 = p207.AbsoluteSize
        if v210 == "ContainerX" then
            return v214.X
        end
        if v210 == "ContainerY" then
            return v214.Y
        end
        local v215 = v214.X
        local v216 = v214.Y
        return math.min(v215, v216)
    end
end
local function v_u_229(p218, p219, p220, p221) -- name: resolveLength
    -- upvalues: (copy) v_u_217
    if p220 == nil then
        return p221
    end
    local v222 = typeof(p220)
    if v222 == "number" then
        return p220
    end
    if v222 == "UDim" then
        local v223 = p218.AbsoluteSize
        local v224 = v223.X
        local v225 = v223.Y
        return math.min(v224, v225) * p220.Scale + p220.Offset
    end
    local v226 = v_u_217(p218, p219, p220.Basis or p220.basis) * (p220.Scale or (p220.scale or 0)) + (p220.Offset or (p220.offset or 0))
    local v227 = p220.Min or p220.min
    local v228 = p220.Max or p220.max
    if v227 ~= nil then
        v226 = math.max(v227, v226)
    end
    if v228 ~= nil then
        v226 = math.min(v228, v226)
    end
    return v226
end
local function v_u_237(p230, p231, p232) -- name: setPathPoints
    -- upvalues: (copy) v_u_204
    local v233 = v_u_204(p231, p230:GetMaxControlPoints())
    local v234 = {}
    for v235 = 1, #v233 do
        local v236 = v233[v235]
        v234[v235] = Path2DControlPoint.new(UDim2.fromScale(v236.x, v236.y), UDim2.fromScale(0, 0), UDim2.fromScale(0, 0))
    end
    p230.Closed = p232
    p230:SetControlPoints(v234)
end
local function v_u_245(p238, p239, p240) -- name: setPathCurvePoints
    -- upvalues: (copy) v_u_237, (copy) v_u_206
    if #p239 > p238:GetMaxControlPoints() then
        local v241 = {}
        for v242 = 1, #p239 do
            v241[v242] = p239[v242].Position
        end
        v_u_237(p238, v241, p240)
    else
        local v243 = {}
        for v244 = 1, #p239 do
            v243[v244] = v_u_206(p239[v244])
        end
        p238.Closed = p240
        p238:SetControlPoints(v243)
    end
end
local function v_u_252(p246, p247, p248) -- name: getOrCreateCap
    local v249 = p246.Caps[p247]
    if v249 and v249:IsA("Frame") then
        return v249
    end
    if v249 then
        v249:Destroy()
    end
    local v250 = Instance.new("Frame")
    v250.Name = p248
    v250.AnchorPoint = Vector2.new(0.5, 0.5)
    v250.BorderSizePixel = 0
    v250.BackgroundTransparency = 0
    v250.Parent = p246.Root
    p246.Caps[p247] = v250
    local v251 = Instance.new("UICorner")
    v251.Name = "Corner"
    v251.Parent = v250
    return v250
end
local function v_u_267(p253, p254, p255, p256, p257, p258, p259, p260) -- name: setCap
    -- upvalues: (copy) v_u_252
    local v261 = p253.Caps[p254]
    if p255 == nil then
        if v261 then
            v261:Destroy()
            p253.Caps[p254] = nil
        end
        return
    else
        local v262 = v_u_252(p253, p254, p254 .. "Corner")
        local v263 = v262:FindFirstChild("Corner")
        if v263 and v263:IsA("UICorner") then
            v263.CornerRadius = p255
        end
        local v264 = p253.Config.ZIndex or 1
        local v265 = p253.Config.CornerZIndex or (p253.Config.CapZIndex or v264 - 1)
        v262.Visible = true
        v262.BackgroundColor3 = p258
        v262.Position = UDim2.fromScale(p256.x, p256.y)
        v262.Size = UDim2.fromOffset(p257, p257)
        v262.ZIndex = v265
        local v266 = v262:FindFirstChild("Stroke")
        if p259 == nil then
            if v266 then
                v266:Destroy()
            end
        else
            if not v266 then
                v266 = Instance.new("UIStroke")
                v266.Name = "Stroke"
                v266.Parent = v262
            end
            if v266:IsA("UIStroke") then
                v266.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                v266.Color = p259.Color
                v266.Thickness = p260
                v266.Transparency = p253.Config.Transparency or 0
                v266.Enabled = true
            end
        end
    end
end
local function v_u_277(p268, p269, p270, p271) -- name: offsetByPixels
    local v272 = p268.AbsoluteSize
    if vector.magnitude(p270) <= 0 or (v272.X <= 0 or v272.Y <= 0) then
        return p269
    end
    local v273 = Vector2.new(p270.x * v272.X, p270.y * v272.Y)
    if v273.Magnitude <= 0 then
        return p269
    end
    local v274 = v273.Unit
    local v275 = v274.X * p271 / v272.X
    local v276 = v274.Y * p271 / v272.Y
    return p269 + vector.create(v275, v276)
end
local function v_u_288(p278, p279, p280, p281, p282) -- name: strokePolylineData
    -- upvalues: (copy) v_u_277
    local v283 = table.clone(p279)
    if p280 then
        v283[1] = v_u_277(p278, v283[1], p279[2] - p279[1], -p282)
    end
    if p281 then
        local v284 = #v283
        local v285 = v_u_277
        local v286 = v283[#v283]
        local v287 = #p279
        v283[v284] = v285(p278, v286, p279[v287] - p279[v287 - 1], p282)
    end
    return v283
end
local function v_u_312(p289, p290, p291, p292, p293) -- name: strokeCurveData
    -- upvalues: (copy) v_u_277
    local v294 = {}
    for v295 = 1, #p290 do
        local v296 = p290[v295]
        v294[v295] = {
            ["Position"] = v296.Position,
            ["LeftTangent"] = v296.LeftTangent,
            ["RightTangent"] = v296.RightTangent
        }
    end
    if p291 then
        local v297 = v294[1]
        v297.LeftTangent = Vector3.new(0, 0, 0)
        local v298 = 1
        local v299 = {
            ["Position"] = nil,
            ["LeftTangent"] = Vector3.new(0, 0, 0),
            ["RightTangent"] = Vector3.new(0, 0, 0)
        }
        local v300 = v_u_277
        local v301 = v297.Position
        local v302 = p290[1]
        local v303 = v302.RightTangent
        if vector.magnitude(v303) <= 0 then
            v303 = p290[2].Position - v302.Position
        end
        v299.Position = v300(p289, v301, v303, -p293)
        table.insert(v294, v298, v299)
    end
    if p292 then
        local v304 = v294[#v294]
        v304.RightTangent = Vector3.new(0, 0, 0)
        local v305 = #v294 + 1
        local v306 = {
            ["Position"] = nil,
            ["LeftTangent"] = Vector3.new(0, 0, 0),
            ["RightTangent"] = Vector3.new(0, 0, 0)
        }
        local v307 = v_u_277
        local v308 = v304.Position
        local v309 = #p290
        local v310 = p290[v309]
        local v311 = -v310.LeftTangent
        if vector.magnitude(v311) <= 0 then
            v311 = v310.Position - p290[v309 - 1].Position
        end
        v306.Position = v307(p289, v308, v311, p293)
        v294[v305] = v306
    end
    return v294
end
local function v_u_344(p313, p314, p315, p316, p317, p318) -- name: render
    -- upvalues: (copy) v_u_229, (copy) v_u_245, (copy) v_u_237, (copy) v_u_312, (copy) v_u_288, (copy) v_u_267
    local v319 = p313.Config
    local v320 = v_u_229(p313.Root, v319, v319.Width or v319.Thickness, 4)
    local v321 = v319.Color or (v319.Color3 or Color3.new(1, 1, 1))
    local _ = v319.Transparency or 0
    local v322 = v319.ZIndex or 1
    local v323 = v319.Visible ~= false
    p313.Root.ZIndex = v322
    local v324 = p313.MainPath
    v324.Thickness = v320
    v324.Color3 = v321
    v324.ZIndex = v322
    v324.Visible = v323
    if p318 then
        v_u_245(p313.MainPath, p314, p315)
    else
        v_u_237(p313.MainPath, p314, p315)
    end
    local v325 = 0
    if p317 then
        local v326 = p313.StrokePath
        if not v326 then
            v326 = Instance.new("Path2D")
            v326.Name = "Stroke"
            v326.Parent = p313.Root
            p313.StrokePath = v326
        end
        v325 = v_u_229(p313.Root, v319, p317.Width, 1)
        local v327 = v320 + v325 * 2
        local v328 = not p315
        if v328 then
            if v323 then
                v328 = p316.Start == nil
            else
                v328 = v323
            end
        end
        local v329 = not p315
        if v329 then
            if v323 then
                v329 = p316.End == nil
            else
                v329 = v323
            end
        end
        local v330 = p317.Color
        local v331 = v322 - 2
        v326.Thickness = v327
        v326.Color3 = v330
        v326.ZIndex = v331
        v326.Visible = v323
        if p318 then
            v_u_245(v326, v_u_312(p313.Root, p314, v328, v329, v325), p315)
        else
            v_u_237(v326, v_u_288(p313.Root, p314, v328, v329, v325), p315)
        end
    else
        local v332 = p313.StrokePath
        if v332 then
            v332:Destroy()
            p313.StrokePath = nil
        end
    end
    local v333 = not p315 and v323
    local v334
    if p318 then
        v334 = p314[1].Position
    else
        v334 = p314[1]
    end
    local v335
    if p318 then
        v335 = p314[#p314].Position
    else
        v335 = p314[#p314]
    end
    local v336 = v_u_267
    local v337 = "Start"
    local v338
    if v333 then
        v338 = p316.Start
    else
        v338 = nil
    end
    v336(p313, v337, v338, v334, v320, v321, p317, v325)
    local v339 = v_u_267
    local v340 = "End"
    local v341
    if v333 then
        v341 = p316.End
    else
        v341 = nil
    end
    v339(p313, v340, v341, v335, v320, v321, p317, v325)
    local v342 = p313.Caps.StartFlatStrokeCap
    if v342 then
        v342:Destroy()
        p313.Caps.StartFlatStrokeCap = nil
    end
    local v343 = p313.Caps.EndFlatStrokeCap
    if v343 then
        v343:Destroy()
        p313.Caps.EndFlatStrokeCap = nil
    end
end
local function v_u_345() -- name: fallbackPoints
    -- upvalues: (copy) v_u_11
    return { v_u_11(Vector2.new(0, 0.5)), (v_u_11(Vector2.new(1, 0.5))) }
end
local function v_u_352(p346) -- name: resolvePathInput
    -- upvalues: (copy) v_u_345, (copy) v_u_11
    local v347 = p346.Config.Path or p346.Config.Points
    if typeof(v347) == "function" then
        v347 = v347({
            ["Config"] = p346.Config,
            ["Progress"] = p346.Config.Progress or 1,
            ["Offset"] = p346.Config.Offset or 0,
            ["Controller"] = p346
        })
    end
    if v347 == nil then
        return v_u_345(), p346.Config.Closed == true
    end
    local v348 = p346.Config.Closed
    local v349
    if typeof(v347) == "table" and v347.Points ~= nil then
        v349 = v347.Points
        if v348 == nil then
            v348 = v347.Closed
        end
    else
        v349 = v347
    end
    local v350 = {}
    for v351 = 1, #v349 do
        v350[v351] = v_u_11(v349[v351])
    end
    if #v350 < 2 then
        v350 = v_u_345()
    end
    return v350, v348 == true
end
local function v_u_358(p353) -- name: getSourcePath
    -- upvalues: (copy) v_u_352, (copy) v_u_51
    local v354 = p353.Config.Path or p353.Config.Points
    if typeof(v354) ~= "function" and (not p353._sourceDirty and p353._source ~= nil) then
        return p353._source
    end
    local v355, v356 = v_u_352(p353)
    local v357 = v_u_51(v355, v356, p353.Config.SamplesPerSegment or p353.Config.Samples)
    p353._source = v357
    p353._sourceDirty = false
    return v357
end
local function v_u_370(p359) -- name: renderController
    -- upvalues: (copy) v_u_358, (copy) v_u_2, (copy) v_u_174, (copy) v_u_344, (copy) v_u_197
    local v360 = v_u_358(p359)
    local v361 = p359.Config.Corners
    local v362 = {}
    local v363
    if typeof(v361) == "UDim" then
        v363 = v361
    elseif v361 == true then
        v363 = v_u_2
    elseif v361 then
        v363 = v361.Start
    else
        v363 = nil
    end
    v362.Start = v363
    if typeof(v361) ~= "UDim" then
        if v361 == true then
            v361 = v_u_2
        elseif v361 then
            v361 = v361.End
        else
            v361 = nil
        end
    end
    v362.End = v361
    local v364 = p359.Config.Stroke
    local v365
    if v364 then
        v365 = {
            ["Width"] = typeof(v364) == "Color3" and 1 or v364.Width
        }
        if typeof(v364) ~= "Color3" then
            v364 = v364.Color
        end
        v365.Color = v364
    else
        v365 = nil
    end
    local v366, v367 = v_u_174(v360, p359.Config.Progress or 1, p359.Config.Offset or 0)
    if v366 then
        v_u_344(p359, v366, v367, v362, v365, true)
    else
        local v368, v369 = v_u_197(v360, p359.Config.Progress or 1, p359.Config.Offset or 0)
        v_u_344(p359, v368, v369, v362, v365, false)
    end
end
function v_u_4.Render(p371) -- name: Render
    -- upvalues: (copy) v_u_370
    v_u_370(p371)
    return p371
end
function v_u_4.Update(p372, p373) -- name: Update
    -- upvalues: (copy) v_u_1, (copy) v_u_370
    for v374 in p373 do
        if not v_u_1[v374] then
            continue
        end
        p372._sourceDirty = true
    end
    for v375, v376 in p373 do
        p372.Config[v375] = v376
    end
    v_u_370(p372)
    return p372
end
function v_u_4.SetPath(p377, p378) -- name: SetPath
    -- upvalues: (copy) v_u_370
    p377.Config.Path = p378
    p377._sourceDirty = true
    v_u_370(p377)
    return p377
end
function v_u_4.SetProgress(p379, p380) -- name: SetProgress
    -- upvalues: (copy) v_u_370
    p379.Config.Progress = p380
    v_u_370(p379)
    return p379
end
function v_u_4.SetOffset(p381, p382) -- name: SetOffset
    -- upvalues: (copy) v_u_370
    p381.Config.Offset = p382
    v_u_370(p381)
    return p381
end
function v_u_4.SetWidth(p383, p384) -- name: SetWidth
    -- upvalues: (copy) v_u_370
    p383.Config.Width = p384
    v_u_370(p383)
    return p383
end
function v_u_4.SetViewportSize(p385, p386) -- name: SetViewportSize
    -- upvalues: (copy) v_u_370
    p385.Config.ViewportSize = p386
    v_u_370(p385)
    return p385
end
function v_u_4.SetColor(p387, p388) -- name: SetColor
    -- upvalues: (copy) v_u_370
    p387.Config.Color = p388
    v_u_370(p387)
    return p387
end
function v_u_4.SetCorners(p389, p390) -- name: SetCorners
    -- upvalues: (copy) v_u_370
    p389.Config.Corners = p390
    v_u_370(p389)
    return p389
end
function v_u_4.SetStroke(p391, p392) -- name: SetStroke
    -- upvalues: (copy) v_u_370
    p391.Config.Stroke = p392
    v_u_370(p391)
    return p391
end
function v_u_4.SetVisible(p393, p394) -- name: SetVisible
    -- upvalues: (copy) v_u_370
    p393.Config.Visible = p394
    v_u_370(p393)
    return p393
end
function v_u_4.SetZIndex(p395, p396) -- name: SetZIndex
    -- upvalues: (copy) v_u_370
    p395.Root.ZIndex = p396
    p395.Config.ZIndex = p396
    v_u_370(p395)
    return p395
end
function v_u_4.GetProgress(p397) -- name: GetProgress
    return p397.Config.Progress or 1
end
function v_u_4.GetOffset(p398) -- name: GetOffset
    return p398.Config.Offset or 0
end
function v_u_4.GetLength(p399) -- name: GetLength
    -- upvalues: (copy) v_u_358
    return v_u_358(p399).Length
end
function v_u_4.GetPointAt(p400, p401) -- name: GetPointAt
    -- upvalues: (copy) v_u_9, (copy) v_u_358, (copy) v_u_72
    local v402 = v_u_9
    local v403 = v_u_358(p400)
    local v404
    if v403.Closed then
        local v405 = v_u_72
        local v406 = p401 % 1
        if v406 < 0 then
            v406 = v406 + 1
        end
        v404 = v405(v403, v406 * v403.Length)
    else
        v404 = v_u_72(v403, (p401 < 0 and 0 or (p401 > 1 and 1 or p401)) * v403.Length)
    end
    return v402(v404)
end
function v_u_4.GetTangentAt(p407, p408) -- name: GetTangentAt
    -- upvalues: (copy) v_u_358, (copy) v_u_72, (copy) v_u_9
    local v409 = v_u_358(p407)
    local v410 = #v409.Polyline * 2
    local v411 = 1 / math.max(v410, 100)
    local v412 = p408 - v411
    local v413
    if v409.Closed then
        local v414 = v_u_72
        local v415 = v412 % 1
        if v415 < 0 then
            v415 = v415 + 1
        end
        v413 = v414(v409, v415 * v409.Length)
    else
        v413 = v_u_72(v409, (v412 < 0 and 0 or (v412 > 1 and 1 or v412)) * v409.Length)
    end
    local v416 = p408 + v411
    local v417
    if v409.Closed then
        local v418 = v_u_72
        local v419 = v416 % 1
        if v419 < 0 then
            v419 = v419 + 1
        end
        v417 = v418(v409, v419 * v409.Length)
    else
        v417 = v_u_72(v409, (v416 < 0 and 0 or (v416 > 1 and 1 or v416)) * v409.Length)
    end
    local v420 = v417 - v413
    return v_u_9(vector.magnitude(v420) <= 0 and Vector3.new(1, 0, 0) or vector.normalize(v420))
end
function v_u_4.GetStartPoint(p421) -- name: GetStartPoint
    -- upvalues: (copy) v_u_197, (copy) v_u_358, (copy) v_u_9
    return v_u_9(v_u_197(v_u_358(p421), p421.Config.Progress or 1, p421.Config.Offset or 0)[1])
end
function v_u_4.GetEndPoint(p422) -- name: GetEndPoint
    -- upvalues: (copy) v_u_197, (copy) v_u_358, (copy) v_u_9
    local v423 = v_u_197(v_u_358(p422), p422.Config.Progress or 1, p422.Config.Offset or 0)
    return v_u_9(v423[#v423])
end
function v_u_4.GetConfig(p424) -- name: GetConfig
    return table.clone(p424.Config)
end
function v_u_4.Destroy(p425) -- name: Destroy
    p425.Root:Destroy()
end
return {
    ["new"] = function(p426, p427) -- name: new
        -- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_370
        local v428 = table.clone(p427 or {})
        local v429 = Instance.new("Frame")
        v429.Name = v428.Name or script.Name
        v429.BackgroundTransparency = 1
        v429.BorderSizePixel = 0
        v429.ClipsDescendants = false
        v429.Position = v428.Position or UDim2.fromScale(0, 0)
        v429.Size = v428.Size or UDim2.fromScale(1, 1)
        v429.AnchorPoint = v428.AnchorPoint or v_u_3
        v429.ZIndex = v428.ZIndex or 1
        v429.Parent = p426
        local v430 = Instance.new("Path2D")
        v430.Name = "Inner"
        v430.Parent = v429
        v428.Name = nil
        v428.Position = nil
        v428.Size = nil
        v428.AnchorPoint = nil
        local v431 = v_u_4
        local v432 = setmetatable({
            ["Root"] = nil,
            ["MainPath"] = nil,
            ["StrokePath"] = nil,
            ["Caps"] = nil,
            ["Config"] = nil,
            ["_source"] = nil,
            ["_sourceDirty"] = true,
            ["Root"] = v429,
            ["MainPath"] = v430,
            ["Caps"] = {},
            ["Config"] = v428
        }, v431)
        v_u_370(v432)
        return v432
    end,
    ["point"] = function(p433, p434, p435) -- name: point
        -- upvalues: (copy) v_u_7, (copy) v_u_3
        local v436 = {
            ["Position"] = v_u_7(p433)
        }
        local v437
        if p434 == nil then
            v437 = v_u_3
        else
            v437 = v_u_7(p434)
        end
        v436.LeftTangent = v437
        local v438
        if p435 == nil then
            v438 = v_u_3
        else
            v438 = v_u_7(p435)
        end
        v436.RightTangent = v438
        return v436
    end
}
