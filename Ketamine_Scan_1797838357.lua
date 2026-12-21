return function(p1) -- name: read
    if type(p1) == "function" then
        return p1()
    else
        return p1
    end
end
