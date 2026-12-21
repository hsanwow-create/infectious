local v_u_1 = game:GetService("AssetService")
local v2 = {}
local v_u_3 = {}
local function v_u_7(p4, p5, p6) -- name: signedDistance
    return (p4 - p5):Dot(p6)
end
local function v_u_21(p8, p9) -- name: getSourceInfo
    if p8:IsA("MeshPart") then
        local v10 = {
            ["OriginalPart"] = p8,
            ["SourceObject"] = p8
        }
        local v11
        if p8:IsA("MeshPart") then
            v11 = p8.MeshContent
        else
            local v12 = p8.MeshId ~= ""
            assert(v12, "SpecialMesh has no MeshId")
            v11 = Content.fromUri(p8.MeshId)
        end
        v10.MeshContent = v11
        v10.CFrame = p8.CFrame
        v10.Parent = p9 or p8.Parent
        v10.Color = p8.Color
        v10.Material = p8.Material
        v10.MaterialVariant = p8.MaterialVariant
        v10.Transparency = p8.Transparency
        v10.Reflectance = p8.Reflectance
        v10.Anchored = p8.Anchored
        v10.CastShadow = p8.CastShadow
        v10.Massless = p8.Massless
        local v13
        if p8:IsA("MeshPart") then
            v13 = p8.TextureID
        else
            v13 = p8.TextureId
        end
        v10.TextureId = v13
        v10.DisplaySize = p8.Size
        return v10
    end
    local v14 = p8.Parent
    local v15
    if v14 then
        v15 = v14:IsA("BasePart")
    else
        v15 = v14
    end
    assert(v15, "SpecialMesh must be parented to a BasePart")
    local v16 = v14.Size * p8.Scale
    local v17 = {
        ["OriginalPart"] = v14,
        ["SourceObject"] = p8
    }
    local v18
    if p8:IsA("MeshPart") then
        v18 = p8.MeshContent
    else
        local v19 = p8.MeshId ~= ""
        assert(v19, "SpecialMesh has no MeshId")
        v18 = Content.fromUri(p8.MeshId)
    end
    v17.MeshContent = v18
    v17.CFrame = v14.CFrame * CFrame.new(p8.Offset)
    v17.Parent = p9 or v14.Parent
    v17.Color = v14.Color
    v17.Material = v14.Material
    v17.MaterialVariant = v14.MaterialVariant
    v17.Transparency = v14.Transparency
    v17.Reflectance = v14.Reflectance
    v17.Anchored = v14.Anchored
    v17.CastShadow = v14.CastShadow
    v17.Massless = v14.Massless
    local v20
    if p8:IsA("MeshPart") then
        v20 = p8.TextureID
    else
        v20 = p8.TextureId
    end
    v17.TextureId = v20
    v17.DisplaySize = v16
    return v17
end
local function v_u_36(p_u_22) -- name: loadSourceMesh
    -- upvalues: (copy) v_u_3, (copy) v_u_1
    local v23
    if p_u_22:IsA("MeshPart") then
        if p_u_22.MeshId == "" then
            local v24 = p_u_22.MeshContent
            v23 = "MeshPartContent:" .. tostring(v24)
        else
            v23 = "MeshPart:" .. p_u_22.MeshId
        end
    else
        v23 = "SpecialMesh:" .. p_u_22.MeshId
    end
    local v25 = v_u_3[v23]
    if v25 then
        v25.Users = v25.Users + 1
        return v25.Mesh
    end
    local v_u_26 = nil
    local function v31()
        -- upvalues: (ref) v_u_26, (ref) v_u_1, (copy) p_u_22
        local v27 = v_u_1
        local v28 = p_u_22
        local v29
        if v28:IsA("MeshPart") then
            v29 = v28.MeshContent
        else
            local v30 = v28.MeshId ~= ""
            assert(v30, "SpecialMesh has no MeshId")
            v29 = Content.fromUri(v28.MeshId)
        end
        v_u_26 = v27:CreateEditableMeshAsync(v29, {
            ["FixedSize"] = true
        })
    end
    local v32, v33 = pcall(v31)
    local v34 = v32 and v_u_26
    local v35 = "Unable to load source mesh: " .. tostring(v33)
    assert(v34, v35)
    v_u_3[v23] = {
        ["Mesh"] = nil,
        ["Users"] = 1,
        ["Mesh"] = v_u_26
    }
    return v_u_26
end
function v2.preload(p37) -- name: preload
    -- upvalues: (copy) v_u_36
    local v38 = p37:IsA("MeshPart") or p37:IsA("SpecialMesh")
    assert(v38, "preload() requires a MeshPart or SpecialMesh")
    return v_u_36(p37)
end
function v2.clearCache() -- name: clearCache
    -- upvalues: (copy) v_u_3
    for v39, v40 in v_u_3 do
        v40.Mesh:Destroy()
        v_u_3[v39] = nil
    end
end
local function v_u_42() -- name: createOutputContext
    -- upvalues: (copy) v_u_1
    local v41 = v_u_1:CreateEditableMesh()
    assert(v41, "Could not create output EditableMesh; client memory budget may be exhausted")
    return {
        ["Mesh"] = v41,
        ["SourceVertexMap"] = {},
        ["EdgeVertexMap"] = {},
        ["UVMap"] = {},
        ["NormalMap"] = {}
    }
end
local function v_u_49(p43, p44) -- name: getOrAddVertex
    if p44.SourceVertexId then
        local v45 = p43.SourceVertexMap[p44.SourceVertexId]
        if v45 then
            return v45
        end
        local v46 = p43.Mesh:AddVertex(p44.Position)
        p43.SourceVertexMap[p44.SourceVertexId] = v46
        return v46
    end
    if not p44.EdgeKey then
        return p43.Mesh:AddVertex(p44.Position)
    end
    local v47 = p43.EdgeVertexMap[p44.EdgeKey]
    if v47 then
        return v47
    end
    local v48 = p43.Mesh:AddVertex(p44.Position)
    p43.EdgeVertexMap[p44.EdgeKey] = v48
    return v48
end
local function v_u_113(p50, p51, p52, p53) -- name: addTriangle
    -- upvalues: (copy) v_u_49
    if (p52.Position - p51.Position):Cross(p53.Position - p51.Position).Magnitude > 0.00001 then
        local v54 = v_u_49(p50, p51)
        local v55 = v_u_49(p50, p52)
        local v56 = v_u_49(p50, p53)
        local v57 = p50.Mesh:AddTriangle(v54, v55, v56)
        local v58 = p50.Mesh
        local v59 = {}
        local v60 = p51.UV
        local v61 = string.format
        local v62 = v60.X * 100000
        local v63 = math.round(v62)
        local v64 = v60.Y * 100000
        local v65 = v61("%d,%d", v63, (math.round(v64)))
        local v66 = p50.UVMap[v65]
        if not v66 then
            v66 = p50.Mesh:AddUV(v60)
            p50.UVMap[v65] = v66
        end
        local v67 = p52.UV
        local v68 = string.format
        local v69 = v67.X * 100000
        local v70 = math.round(v69)
        local v71 = v67.Y * 100000
        local v72 = v68("%d,%d", v70, (math.round(v71)))
        local v73 = p50.UVMap[v72]
        if not v73 then
            v73 = p50.Mesh:AddUV(v67)
            p50.UVMap[v72] = v73
        end
        local v74 = p53.UV
        local v75 = string.format
        local v76 = v74.X * 100000
        local v77 = math.round(v76)
        local v78 = v74.Y * 100000
        local v79 = v75("%d,%d", v77, (math.round(v78)))
        local v80 = p50.UVMap[v79]
        if not v80 then
            v80 = p50.Mesh:AddUV(v74)
            p50.UVMap[v79] = v80
        end
        __set_list(v59, 1, {v66, v73, v80})
        v58:SetFaceUVs(v57, v59)
        local v81 = p50.Mesh
        local v82 = {}
        local v83 = p51.Normal
        local v84 = v83.Magnitude <= 0.00001 and Vector3.new(0, 1, 0) or v83.Unit
        local v85 = string.format
        local v86 = v84.X * 100000
        local v87 = math.round(v86)
        local v88 = v84.Y * 100000
        local v89 = math.round(v88)
        local v90 = v84.Z * 100000
        local v91 = v85("%d,%d,%d", v87, v89, (math.round(v90)))
        local v92 = p50.NormalMap[v91]
        if not v92 then
            v92 = p50.Mesh:AddNormal(v84)
            p50.NormalMap[v91] = v92
        end
        local v93 = p52.Normal
        local v94 = v93.Magnitude <= 0.00001 and Vector3.new(0, 1, 0) or v93.Unit
        local v95 = string.format
        local v96 = v94.X * 100000
        local v97 = math.round(v96)
        local v98 = v94.Y * 100000
        local v99 = math.round(v98)
        local v100 = v94.Z * 100000
        local v101 = v95("%d,%d,%d", v97, v99, (math.round(v100)))
        local v102 = p50.NormalMap[v101]
        if not v102 then
            v102 = p50.Mesh:AddNormal(v94)
            p50.NormalMap[v101] = v102
        end
        local v103 = p53.Normal
        local v104 = v103.Magnitude <= 0.00001 and Vector3.new(0, 1, 0) or v103.Unit
        local v105 = string.format
        local v106 = v104.X * 100000
        local v107 = math.round(v106)
        local v108 = v104.Y * 100000
        local v109 = math.round(v108)
        local v110 = v104.Z * 100000
        local v111 = v105("%d,%d,%d", v107, v109, (math.round(v110)))
        local v112 = p50.NormalMap[v111]
        if not v112 then
            v112 = p50.Mesh:AddNormal(v104)
            p50.NormalMap[v111] = v112
        end
        __set_list(v82, 1, {v92, v102, v112})
        v81:SetFaceNormals(v57, v82)
    end
end
local function v_u_117(p114, p115) -- name: addPolygon
    -- upvalues: (copy) v_u_113
    if #p115 >= 3 then
        for v116 = 2, #p115 - 1 do
            v_u_113(p114, p115[1], p115[v116], p115[v116 + 1])
        end
    end
end
local function v_u_129(p118, p119, p120, p121, p122) -- name: interpolateVertex
    local v123 = p120 - p121
    local v124 = math.abs(v123) <= 0.00001 and 0.5 or p120 / v123
    local v125 = math.clamp(v124, 0, 1)
    local v126 = {
        ["Position"] = nil,
        ["UV"] = nil,
        ["Normal"] = nil,
        ["SourceVertexId"] = nil,
        ["EdgeKey"] = nil,
        ["Position"] = p118.Position:Lerp(p119.Position, v125),
        ["UV"] = p118.UV:Lerp(p119.UV, v125)
    }
    local v127 = p118.Normal:Lerp(p119.Normal, v125)
    local v128 = p118.Normal
    if v127.Magnitude > 0.00001 then
        v128 = v127.Unit
    end
    v126.Normal = v128
    v126.EdgeKey = p122
    return v126
end
local function v_u_147(p130, p131, p132) -- name: clipTriangle
    -- upvalues: (copy) v_u_129
    local v133 = {}
    for v134 = 1, 3 do
        local v135 = v134 == 3 and 1 or v134 + 1
        local v136 = p130[v134]
        local v137 = p130[v135]
        local v138 = p131[v134]
        local v139 = p131[v135]
        local v140
        if p132 then
            v140 = v138 >= -0.00001
        else
            v140 = v138 <= 0.00001
        end
        local v141
        if p132 then
            v141 = v139 >= -0.00001
        else
            v141 = v139 <= 0.00001
        end
        if v140 then
            table.insert(v133, v136)
        end
        if v140 == v141 then
            continue
        end
        local v142 = v136.SourceVertexId
        local v143 = v137.SourceVertexId
        assert(v142 and v143, "Input triangle vertex is missing SourceVertexId")
        local v144 = v_u_129
        if v143 >= v142 then
            local v145 = v142
            v142 = v143
            v143 = v145
        end
        local v146 = v144(v136, v137, v138, v139, tostring(v143) .. ":" .. tostring(v142))
        table.insert(v133, v146)
    end
    return v133
end
local function v_u_178(p148, p149) -- name: collectIntersectionSegment
    local v150 = {}
    local v151 = {}
    for v152 = 1, 3 do
        local v153 = v152 == 3 and 1 or v152 + 1
        local v154 = p148[v152]
        local v155 = p148[v153]
        local v156 = p149[v152]
        local v157 = p149[v153]
        local v158 = v156 > 0.00001 and 1 or (v156 < -0.00001 and -1 or 0)
        local v159 = v157 > 0.00001 and 1 or (v157 < -0.00001 and -1 or 0)
        if v158 == 0 then
            local v160 = v154.Position
            local v161 = string.format
            local v162 = v160.X * 100000
            local v163 = math.round(v162)
            local v164 = v160.Y * 100000
            local v165 = math.round(v164)
            local v166 = v160.Z * 100000
            local v167 = v161("%d,%d,%d", v163, v165, (math.round(v166)))
            if not v151[v167] then
                v151[v167] = true
                local v168 = v154.Position
                table.insert(v150, v168)
            end
        end
        if v158 * v159 >= 0 then
            continue
        end
        local v169 = v156 / (v156 - v157)
        local v170 = v154.Position:Lerp(v155.Position, v169)
        local v171 = string.format
        local v172 = v170.X * 100000
        local v173 = math.round(v172)
        local v174 = v170.Y * 100000
        local v175 = math.round(v174)
        local v176 = v170.Z * 100000
        local v177 = v171("%d,%d,%d", v173, v175, (math.round(v176)))
        if v151[v177] then
            continue
        end
        v151[v177] = true
        table.insert(v150, v170)
    end
    if #v150 == 2 then
        return (v150[1] - v150[2]).Magnitude > 0.00001 and {
            ["A"] = v150[1],
            ["B"] = v150[2]
        } or nil
    else
        return nil
    end
end
local function v_u_311(p179) -- name: buildLoops
    local v180 = {}
    local v181 = {}
    local v182 = {}
    for _, v183 in p179 do
        local v184 = v183.A
        local v185 = v183.B
        local v186 = string.format
        local v187 = v184.X * 100000
        local v188 = math.round(v187)
        local v189 = v184.Y * 100000
        local v190 = math.round(v189)
        local v191 = v184.Z * 100000
        local v192 = v186("%d,%d,%d", v188, v190, (math.round(v191)))
        v180[v192] = v184
        v181[v192] = v181[v192] or {}
        local v193 = v181[v192]
        table.insert(v193, v185)
        local v194 = v183.B
        local v195 = v183.A
        local v196 = string.format
        local v197 = v194.X * 100000
        local v198 = math.round(v197)
        local v199 = v194.Y * 100000
        local v200 = math.round(v199)
        local v201 = v194.Z * 100000
        local v202 = v196("%d,%d,%d", v198, v200, (math.round(v201)))
        v180[v202] = v194
        v181[v202] = v181[v202] or {}
        local v203 = v181[v202]
        table.insert(v203, v195)
        local v204 = v183.A
        local v205 = v183.B
        local v206 = string.format
        local v207 = v204.X * 100000
        local v208 = math.round(v207)
        local v209 = v204.Y * 100000
        local v210 = math.round(v209)
        local v211 = v204.Z * 100000
        local v212 = v206("%d,%d,%d", v208, v210, (math.round(v211)))
        local v213 = string.format
        local v214 = v205.X * 100000
        local v215 = math.round(v214)
        local v216 = v205.Y * 100000
        local v217 = math.round(v216)
        local v218 = v205.Z * 100000
        local v219 = v213("%d,%d,%d", v215, v217, (math.round(v218)))
        if v219 < v212 then
            local v220 = v219
            v219 = v212
            v212 = v220
        end
        v182[v212 .. "|" .. v219] = true
    end
    local v221 = {}
    while true do
        while true do
            local v222 = next(v182) and next(v182)
            if not v222 then
                return v221
            end
            local v223 = string.find(v222, "|", 1, true)
            if v223 then
                break
            end
            v182[v222] = nil
        end
        local v224 = v223 - 1
        local v225 = v180[string.sub(v222, 1, v224)]
        if v225 then
            local v226 = v225
            local v227 = false
            local v228 = { v225 }
            local v229 = nil
            for _ = 1, #p179 + 2 do
                local v230 = string.format
                local v231 = v225.X * 100000
                local v232 = math.round(v231)
                local v233 = v225.Y * 100000
                local v234 = math.round(v233)
                local v235 = v225.Z * 100000
                local v236 = v181[v230("%d,%d,%d", v232, v234, (math.round(v235)))] or {}
                local v237 = nil
                for _, v238 in v236 do
                    local v239 = string.format
                    local v240 = v225.X * 100000
                    local v241 = math.round(v240)
                    local v242 = v225.Y * 100000
                    local v243 = math.round(v242)
                    local v244 = v225.Z * 100000
                    local v245 = v239("%d,%d,%d", v241, v243, (math.round(v244)))
                    local v246 = string.format
                    local v247 = v238.X * 100000
                    local v248 = math.round(v247)
                    local v249 = v238.Y * 100000
                    local v250 = math.round(v249)
                    local v251 = v238.Z * 100000
                    local v252 = v246("%d,%d,%d", v248, v250, (math.round(v251)))
                    if v252 >= v245 then
                        local v253 = v245
                        v245 = v252
                        v252 = v253
                    end
                    if not v182[v252 .. "|" .. v245] then
                        continue
                    end
                    if v229 then
                        local v254 = string.format
                        local v255 = v238.X * 100000
                        local v256 = math.round(v255)
                        local v257 = v238.Y * 100000
                        local v258 = math.round(v257)
                        local v259 = v238.Z * 100000
                        local v260 = v254("%d,%d,%d", v256, v258, (math.round(v259)))
                        local v261 = string.format
                        local v262 = v229.X * 100000
                        local v263 = math.round(v262)
                        local v264 = v229.Y * 100000
                        local v265 = math.round(v264)
                        local v266 = v229.Z * 100000
                        if v260 == v261("%d,%d,%d", v263, v265, (math.round(v266))) then
                            continue
                        end
                        v237 = v238
                    else
                        v237 = v238
                    end
                end
                if not v237 then
                    for _, v267 in v236 do
                        local v268 = string.format
                        local v269 = v225.X * 100000
                        local v270 = math.round(v269)
                        local v271 = v225.Y * 100000
                        local v272 = math.round(v271)
                        local v273 = v225.Z * 100000
                        local v274 = v268("%d,%d,%d", v270, v272, (math.round(v273)))
                        local v275 = string.format
                        local v276 = v267.X * 100000
                        local v277 = math.round(v276)
                        local v278 = v267.Y * 100000
                        local v279 = math.round(v278)
                        local v280 = v267.Z * 100000
                        local v281 = v275("%d,%d,%d", v277, v279, (math.round(v280)))
                        if v281 >= v274 then
                            local v282 = v274
                            v274 = v281
                            v281 = v282
                        end
                        if not v182[v281 .. "|" .. v274] then
                            continue
                        end
                        v237 = v267
                    end
                end
                if not v237 then
                    break
                end
                local v283 = string.format
                local v284 = v225.X * 100000
                local v285 = math.round(v284)
                local v286 = v225.Y * 100000
                local v287 = math.round(v286)
                local v288 = v225.Z * 100000
                local v289 = v283("%d,%d,%d", v285, v287, (math.round(v288)))
                local v290 = string.format
                local v291 = v237.X * 100000
                local v292 = math.round(v291)
                local v293 = v237.Y * 100000
                local v294 = math.round(v293)
                local v295 = v237.Z * 100000
                local v296 = v290("%d,%d,%d", v292, v294, (math.round(v295)))
                if v296 >= v289 then
                    local v297 = v289
                    v289 = v296
                    v296 = v297
                end
                v182[v296 .. "|" .. v289] = nil
                local v298 = string.format
                local v299 = v237.X * 100000
                local v300 = math.round(v299)
                local v301 = v237.Y * 100000
                local v302 = math.round(v301)
                local v303 = v237.Z * 100000
                local v304 = v298("%d,%d,%d", v300, v302, (math.round(v303)))
                local v305 = string.format
                local v306 = v226.X * 100000
                local v307 = math.round(v306)
                local v308 = v226.Y * 100000
                local v309 = math.round(v308)
                local v310 = v226.Z * 100000
                if v304 == v305("%d,%d,%d", v307, v309, (math.round(v310))) then
                    v227 = true
                    break
                end
                table.insert(v228, v237)
                v229 = v225
                v225 = v237
            end
            if not v227 or #v228 < 3 then
                break
            end
            table.insert(v221, v228)
        else
            v182[v222] = nil
        end
    end
end
local function v_u_317(p312) -- name: makePlaneBasis
    local v313 = p312:Dot(Vector3.new(0, 1, 0))
    local v314 = (math.abs(v313) < 0.95 and Vector3.new(0, 1, 0) or Vector3.new(1, 0, 0)):Cross(p312)
    local v315 = v314.Magnitude <= 0.00001 and Vector3.new(1, 0, 0) or v314.Unit
    local v316 = p312:Cross(v315)
    return v315, v316.Magnitude <= 0.00001 and Vector3.new(0, 0, 1) or v316.Unit
end
local function v_u_329(p318, p319, p320) -- name: polygonSignedArea
    local v321 = 0
    for v322 = 1, #p318 do
        local v323 = v322 == #p318 and 1 or v322 + 1
        local v324 = p318[v322]
        local v325 = p318[v323]
        local v326 = v324:Dot(p319)
        local v327 = v324:Dot(p320)
        local v328 = v325:Dot(p319)
        v321 = v321 + (v326 * v325:Dot(p320) - v328 * v327)
    end
    return v321 * 0.5
end
local function v_u_346(p330, p331, p_u_332, p_u_333) -- name: addCapLoop
    -- upvalues: (copy) v_u_317, (copy) v_u_329, (copy) v_u_113
    if #p331 >= 3 then
        local v_u_334, v_u_335 = v_u_317(p_u_332)
        local v336
        if v_u_329(p331, v_u_334, v_u_335) < 0 then
            v336 = {}
            for v337 = #p331, 1, -1 do
                local v338 = p331[v337]
                table.insert(v336, v338)
            end
        else
            v336 = p331
        end
        local v339 = Vector3.new(0, 0, 0)
        for _, v340 in v336 do
            v339 = v339 + v340
        end
        local function v342(p341) -- name: capVertex
            -- upvalues: (copy) v_u_334, (copy) p_u_333, (copy) v_u_335, (copy) p_u_332
            return {
                ["Position"] = nil,
                ["UV"] = nil,
                ["Normal"] = nil,
                ["SourceVertexId"] = nil,
                ["EdgeKey"] = nil,
                ["Position"] = p341,
                ["UV"] = Vector2.new(p341:Dot(v_u_334) * p_u_333, p341:Dot(v_u_335) * p_u_333),
                ["Normal"] = p_u_332
            }
        end
        local v343 = v342(v339 / #v336)
        for v344 = 1, #v336 do
            local v345 = v344 == #v336 and 1 or v344 + 1
            v_u_113(p330, v343, v342(v336[v344]), (v342(v336[v345])))
        end
    end
end
local function v_u_360(p_u_347, p348, p349, p350) -- name: createFragmentPart
    -- upvalues: (copy) v_u_1
    local v_u_351 = nil
    local function v352()
        -- upvalues: (ref) v_u_351, (ref) v_u_1, (copy) p_u_347
        v_u_351 = v_u_1:CreateMeshPartAsync(Content.fromObject(p_u_347.Mesh), {
            ["CollisionFidelity"] = Enum.CollisionFidelity.Box,
            ["RenderFidelity"] = Enum.RenderFidelity.Automatic
        })
    end
    local v353, v354 = pcall(v352)
    local v355 = v353 and v_u_351
    local v356 = "Could not create fragment MeshPart: " .. tostring(v354)
    assert(v355, v356)
    v_u_351.Name = p349
    v_u_351.CFrame = p348.CFrame
    v_u_351.Size = p348.DisplaySize
    v_u_351.Color = p348.Color
    v_u_351.Material = p348.Material
    v_u_351.MaterialVariant = p348.MaterialVariant
    v_u_351.Transparency = p348.Transparency
    v_u_351.Reflectance = p348.Reflectance
    v_u_351.TextureID = p348.TextureId
    local v357
    if p350.Anchored == nil then
        v357 = p348.Anchored
    else
        v357 = p350.Anchored
    end
    v_u_351.Anchored = v357
    v_u_351.CanCollide = p350.CanCollide == true
    v_u_351.CanTouch = p350.CanTouch == true
    v_u_351.CanQuery = p350.CanQuery == true
    local v358
    if p350.CastShadow == nil then
        v358 = p348.CastShadow
    else
        v358 = p350.CastShadow
    end
    v_u_351.CastShadow = v358
    local v359
    if p350.Massless == nil then
        v359 = p348.Massless
    else
        v359 = p350.Massless
    end
    v_u_351.Massless = v359
    v_u_351.Parent = p350.Parent or p348.Parent
    return v_u_351
end
function v2.split(p361, p362) -- name: split
    -- upvalues: (copy) v_u_21, (copy) v_u_36, (copy) v_u_42, (copy) v_u_7, (copy) v_u_147, (copy) v_u_117, (copy) v_u_178, (copy) v_u_311, (copy) v_u_346, (copy) v_u_360
    local v363 = p361:IsA("MeshPart") or p361:IsA("SpecialMesh")
    assert(v363, "split() requires a MeshPart or SpecialMesh")
    local v364 = p362 or {}
    local v365 = v_u_21(p361, v364.Parent)
    local v366 = v_u_36(p361)
    local v367 = v364.PlanePoint or Vector3.new(0, 0, 0)
    local v368 = v364.PlaneNormal or Vector3.new(1, 0, 0)
    local v369 = v368.Magnitude <= 0.00001 and Vector3.new(1, 0, 0) or v368.Unit
    local v370 = v_u_42()
    local v371 = v_u_42()
    local v372 = v364.YieldEveryFaces or 0
    local v373 = {}
    for v374, v375 in v366:GetFaces() do
        local v376 = v366:GetFaceVertices(v375)
        if #v376 ~= 3 then
            continue
        end
        local v377 = v366:GetFaceUVs(v375)
        local v378 = v366:GetFaceNormals(v375)
        local v379 = { v366:GetPosition(v376[1]), v366:GetPosition(v376[2]), v366:GetPosition(v376[3]) }
        local v380 = (v379[2] - v379[1]):Cross(v379[3] - v379[1])
        local v381 = v380.Magnitude <= 0.00001 and Vector3.new(0, 1, 0) or v380.Unit
        local v382 = table.create(3)
        for v383 = 1, 3 do
            local v384 = Vector2.zero
            if v377[v383] then
                v384 = v366:GetUV(v377[v383])
            end
            local v385
            if v378[v383] then
                v385 = v366:GetNormal(v378[v383])
            else
                v385 = v381
            end
            v382[v383] = {
                ["Position"] = nil,
                ["UV"] = nil,
                ["Normal"] = nil,
                ["SourceVertexId"] = nil,
                ["EdgeKey"] = nil,
                ["Position"] = v379[v383],
                ["UV"] = v384,
                ["Normal"] = v385,
                ["SourceVertexId"] = v376[v383]
            }
        end
        local v386 = { (v382[1].Position - v367):Dot(v369), (v382[2].Position - v367):Dot(v369), v_u_7(v382[3].Position, v367, v369) }
        local v387 = v_u_147(v382, v386, true)
        local v388 = v_u_147(v382, v386, false)
        v_u_117(v370, v387)
        v_u_117(v371, v388)
        local v389 = v_u_178(v382, v386)
        if v389 then
            table.insert(v373, v389)
        end
        if v372 <= 0 or v374 % v372 ~= 0 then
            break
        end
        task.wait()
    end
    if v364.Cap ~= false then
        local v390 = v_u_311(v373)
        local v391 = v364.CapUVScale or 1
        for _, v392 in v390 do
            v_u_346(v370, v392, -v369, v391)
            v_u_346(v371, v392, v369, v391)
        end
    end
    local v393 = #v370.Mesh:GetFaces() > 0
    assert(v393, "Positive half contains no triangles; the plane may not intersect the mesh")
    local v394 = #v371.Mesh:GetFaces() > 0
    assert(v394, "Negative half contains no triangles; the plane may not intersect the mesh")
    local v395 = v_u_360(v370, v365, v365.OriginalPart.Name .. "_Positive", v364)
    local v396 = v_u_360(v371, v365, v365.OriginalPart.Name .. "_Negative", v364)
    if v364.HideOriginal ~= false then
        v365.OriginalPart.LocalTransparencyModifier = 1
    end
    return {
        ["PositivePart"] = v395,
        ["NegativePart"] = v396,
        ["PositiveMesh"] = v370.Mesh,
        ["NegativeMesh"] = v371.Mesh,
        ["Destroy"] = function(p397) -- name: Destroy
            if p397.PositivePart then
                p397.PositivePart:Destroy()
            end
            if p397.NegativePart then
                p397.NegativePart:Destroy()
            end
            if p397.PositiveMesh then
                p397.PositiveMesh:Destroy()
            end
            if p397.NegativeMesh then
                p397.NegativeMesh:Destroy()
            end
        end
    }
end
return v2
