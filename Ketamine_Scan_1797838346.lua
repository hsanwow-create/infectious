function deepCopy(p1) -- name: deepCopy
    local v2 = {}
    for v3, v5 in pairs(p1) do
        if type(v5) == "table" then
            local v5 = deepCopy(v5)
        end
        v2[v3] = v5
    end
    return v2
end
return function(p6)
    if type(p6) ~= "table" then
        return p6
    end
    local v7 = {}
    for v8, v10 in pairs(p6) do
        if type(v10) == "table" then
            local v10 = deepCopy(v10)
        end
        v7[v8] = v10
    end
    return v7
end
