function main()
    input = readline("./day2/input.txt")
    base = "roygbv"
    patr = repeat(base,2)
    d = Dict{Char,Dict{Char,Int}}()
    for i = eachindex(base)
        for c = base
            get!(d, base[i], Dict{Char,Int}())[c] = findfirst(c,patr[i:end])-1
            (d[base[i]][c] == 0) && (d[base[i]][c] = length(base))
        end
    end
    act = 'r'
    res = big(0)

    aux = ""
    for c = base[1] * base[end:-1:2]
        aux *= repeat(c,count(c,input))
    end
    input = aux

    for c = input 
        res += d[act][c]
        act = c
    end
    println(res)
end

main()