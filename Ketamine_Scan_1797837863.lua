function splitbyte(p1) -- name: splitbyte
    local v2 = string.byte(p1)
    local v3 = 128
    local v4 = {
        false,
        false,
        false,
        false,
        false,
        false,
        false,
        false
    }
    for v5 = 1, 8 do
        if v3 <= v2 then
            v2 = v2 - v3
            v4[v5] = true
        end
        v3 = v3 / 2
    end
    return v4
end
function formbyte(...) -- name: formbyte
    local v6 = 0
    for v7 = 1, 8 do
        if not select(v7, ...) then
            continue
        end
        v6 = v6 + 2 ^ (8 - v7)
    end
    return string.char(v6)
end
function deflate(p8, ...) -- name: deflate
    return string.pack(string.rep(p8 or "f", #{ ... }), ...)
end
function flate(p9, p10, p11) -- name: flate
    return string.unpack(string.rep(p9 or "f", p11), p10)
end
function getNativeSize(p12) -- name: getNativeSize
    return #string.pack(p12 or "f", 1)
end
local function v17(p13, p14)
    local v15 = {}
    for _, v16 in ipairs(p14:GetEnumItems()) do
        v15[v16.Value] = v16
    end
    p13[p14] = v15
end
local v_u_18 = {}
for _, v19 in ipairs(Enum:GetEnums()) do
    v17(v_u_18, v19)
end
return {
    ["EnumItem"] = function(p20, _, p21, p22)
        -- upvalues: (copy) v_u_18
        if p20 then
            return string.pack("I2", p22.Value)
        else
            return v_u_18[Enum[p21]][string.unpack("I2", p22)]
        end
    end,
    ["ColorSequence"] = function(p23, p24)
        if p23 then
            string.packsize("f I1 I1 I1")
            local v25 = ""
            for _, v26 in ipairs(p24.Keypoints) do
                local v27 = v26.Value
                local v28 = v27.R * 255
                local v29 = math.floor(v28)
                local v30 = v27.G * 255
                local v31 = math.floor(v30)
                local v32 = v27.B * 255
                local v33 = math.floor(v32)
                v25 = v25 .. string.pack("f I1 I1 I1", v26.Time, v29, v31, v33)
            end
            return v25
        else
            local v34 = string.packsize("f I1 I1 I1")
            local v35 = {}
            for v36 = 1, #p24, v34 do
                local v37 = p24:sub(v36, v36 + v34)
                local v38, v39, v40, v41 = string.unpack("f I1 I1 I1", v37)
                local v42 = ColorSequenceKeypoint.new
                local v43 = Color3.new
                local v44 = v39 / 255
                local v45 = v40 / 255
                local v46 = v41 / 255
                table.insert(v35, v42(v38, v43(v44, v45, v46)))
            end
            return ColorSequence.new(v35)
        end
    end,
    ["ColorSequenceKeypoint"] = function(p47, p48)
        if not p47 then
            local v49, v50, v51, v52 = string.unpack("f I1 I1 I1", p48)
            return ColorSequenceKeypoint.new(v49, Color3.new(v50 / 255, v51 / 255, v52 / 255))
        end
        local v53 = p48.Value
        local v54 = v53.R * 255
        local v55 = math.floor(v54)
        local v56 = v53.G * 255
        local v57 = math.floor(v56)
        local v58 = v53.B * 255
        local v59 = math.floor(v58)
        print(v55, v57, v59)
        return string.pack("f I1 I1 I1", p48.Time, v55, v57, v59)
    end,
    ["NumberSequence"] = function(p60, p61)
        if p60 then
            local _ = getNativeSize(nil) * 3
            local v62 = ""
            for _, v63 in ipairs(p61.Keypoints) do
                v62 = v62 .. deflate(nil, v63.Time, v63.Value, v63.Envelope)
            end
            return v62
        else
            local v64 = getNativeSize(nil) * 3
            local v65 = {}
            for v66 = 1, #p61, v64 do
                local v67 = p61:sub(v66, v66 + v64)
                local v68, v69, v70 = flate(nil, v67, 3)
                local v71 = NumberSequenceKeypoint.new
                table.insert(v65, v71(v68, v69, v70))
            end
            return NumberSequence.new(v65)
        end
    end,
    ["NumberSequenceKeypoint"] = function(p72, p73)
        if p72 then
            return deflate(nil, p73.Time, p73.Value, p73.Envelope)
        end
        local v74, v75, v76 = flate(nil, p73, 3)
        return NumberSequenceKeypoint.new(v74, v75, v76)
    end,
    ["Rect"] = function(p77, p78)
        if p77 then
            return deflate(nil, p78.Min.X, p78.Min.Y, p78.Max.X, p78.Max.Y)
        end
        local v79, v80, v81, v82 = flate(nil, p78, 4)
        return Rect.new(v79, v80, v81, v82)
    end,
    ["Ray"] = function(p83, p84)
        if p83 then
            return deflate(nil, p84.Orgin.X, p84.Orgin.Y, p84.Orgin.Z, p84.Direction.X, p84.Direction.Y, p84.Direction.Z)
        end
        local v85, v86, v87, v88, v89, v90 = flate(nil, p84, 6)
        return Ray.new((Vector3.new(v85, v86, v87, v88, v89, v90)))
    end,
    ["PhysicalProperties"] = function(p91, p92)
        if p91 then
            return deflate(nil, p92.Density, p92.Friction, p92.Elasticity, p92.FrictionWeight, p92.ElasticityWeight)
        end
        local v93, v94, v95, v96, v97 = flate(nil, p92, 5)
        return PhysicalProperties.new(v93, v94, v95, v96, v97)
    end,
    ["NumberRange"] = function(p98, p99)
        if p98 then
            return deflate(nil, p99.Min, p99.Max)
        end
        local v100, v101 = flate(nil, p99, 2)
        return NumberRange.new(v100, v101)
    end,
    ["UDim"] = function(p102, p103)
        if p102 then
            return deflate(nil, p103.Scale, p103.Offset)
        end
        local v104, v105 = flate(nil, p103, 2)
        return UDim2.new(v104, v105)
    end,
    ["Color3"] = function(p106, p107)
        if not p106 then
            local v108, v109, v110 = flate("I1", p107, 3)
            local v111 = v108 / 255
            local v112 = v109 / 255
            local v113 = v110 / 255
            return Color3.new(v111, v112, v113)
        end
        local v114 = p107.R * 255
        local v115 = math.round(v114)
        local v116 = p107.G * 255
        local v117 = math.round(v116)
        local v118 = p107.B * 255
        local v119 = math.round(v118)
        return deflate("I1", v115, v117, v119)
    end,
    ["UDim2"] = function(p120, p121)
        if p120 then
            return deflate(nil, p121.X.Scale, p121.X.Offset, p121.Y.Scale, p121.Y.Offset)
        end
        local v122, v123, v124, v125 = flate(nil, p121, 4)
        return UDim2.new(v122, v123, v124, v125)
    end,
    ["Vector3"] = function(p126, p127)
        if not p126 then
            local v128, v129, v130 = flate(nil, p127, 3)
            return Vector3.new(v128, v129, v130)
        end
        if p127 then
            return deflate(nil, p127.X, p127.Y, p127.Z)
        end
    end,
    ["Vector3int16"] = function(p131, p132)
        if not p131 then
            local v133, v134, v135 = flate("i2", p132, 3)
            return Vector3.new(v133, v134, v135)
        end
        if p132 then
            return deflate("i2", p132.X, p132.Y, p132.Z)
        end
    end,
    ["Vector2"] = function(p136, p137)
        if not p136 then
            local v138, v139 = flate(nil, p137, 2)
            return Vector2.new(v138, v139)
        end
        if p137 then
            return deflate(nil, p137.X, p137.Y)
        end
    end,
    ["Vector2int16"] = function(p140, p141)
        if not p140 then
            local v142, v143 = flate("i2", p141, 2)
            return Vector2.new(v142, v143)
        end
        if p141 then
            return deflate("i2", p141.X, p141.Y)
        end
    end,
    ["Content"] = function(_, p144)
        return p144
    end,
    ["ProtectedString"] = function(_, p145)
        return p145
    end,
    ["string"] = function(_, p146)
        return p146
    end,
    ["bool"] = function(p147, p148)
        if p147 then
            return ({
                [true] = "#",
                [false] = "$"
            })[p148]
        else
            return ({
                ["#"] = true,
                ["$"] = false
            })[p148]
        end
    end,
    ["float"] = function(p149, p150)
        if p149 then
            return deflate("f", p150)
        else
            return flate("f", p150, 1)
        end
    end,
    ["double"] = function(p151, p152)
        if p151 then
            return deflate("d", p152)
        else
            return flate("d", p152, 1)
        end
    end,
    ["int"] = function(p153, p154)
        if p153 then
            return deflate("i", (math.floor(p154)))
        else
            return flate("i", p154, 1)
        end
    end,
    ["int64"] = function(p155, p156)
        if p155 then
            return deflate("i8", (math.floor(p156)))
        else
            return flate("i8", p156, 1)
        end
    end,
    ["SurfaceType"] = function(p157, p158)
        -- upvalues: (copy) v_u_18
        if p157 then
            return deflate(nil, p158.Value)
        end
        local v159 = flate(nil, p158, 1)
        return v_u_18[Enum.SurfaceType][v159]
    end,
    ["BrickColor"] = function(p160, p161)
        if not p160 then
            local v162 = flate(nil, p161, 1)
            return BrickColor.new(v162)
        end
        local v163 = deflate
        local v164 = p161.Number
        return v163(nil, (math.floor(v164)))
    end,
    ["Material"] = function(p165, p166)
        -- upvalues: (copy) v_u_18
        if p165 then
            return deflate(nil, p166.Value)
        end
        local v167 = flate(nil, p166, 1)
        return v_u_18[Enum.Material][v167]
    end,
    ["Faces"] = function(p168, p169)
        if p168 then
            local v170 = splitbyte("\0")
            for v171, v172 in ipairs(table.pack(p169.Top, p169.Bottom, p169.Left, p169.Right, p169.Back, p169.Front)) do
                v170[v171] = v172
            end
            return formbyte(p169)
        end
        local v173 = splitbyte(p169)
        local v174 = {}
        for v175, v176 in ipairs(v173) do
            if v175 > 5 then
                continue
            end
            v174[v175] = v176
        end
        return Faces.new(table.unpack(v174))
    end,
    ["CFrame"] = function(p177, p178)
        if p177 then
            return deflate(nil, p178:components())
        end
        local v179, v180, v181, v182, v183, v184, v185, v186, v187, v188, v189, v190 = flate(nil, p178, 12)
        return CFrame.new(v179, v180, v181, v182, v183, v184, v185, v186, v187, v188, v189, v190)
    end,
    ["CoordinateFrame"] = function(p191, p192)
        if p191 then
            return deflate(nil, p192:components())
        end
        local v193, v194, v195, v196, v197, v198, v199, v200, v201, v202, v203, v204 = flate(nil, p192, 12)
        return CFrame.new(v193, v194, v195, v196, v197, v198, v199, v200, v201, v202, v203, v204)
    end
}
