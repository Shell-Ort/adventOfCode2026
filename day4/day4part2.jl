
# Es mas eficiente evidentemente
function main()::Nothing
    s = "day4/input.txt" |> readlines |> join |> codeunits
    n = length(s)
    sol = n
    int = UInt8('?')
    for len = 1:n 
        ok = true
        for i = 1:len 
            c = int
            for j = i:len:n 
                d = s[j]
                d == int && continue
                if c == int 
                    c = d 
                elseif c != d 
                    ok = false
                    break
                end
            end
            ok || break
        end
        if ok
            sol = len
            break
        end
    end

    println(sol)
end

@time main()