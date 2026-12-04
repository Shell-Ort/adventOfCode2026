
# un poco de combinatoria
function main()::Nothing
    input = "day4/input.txt" |> readlines
    colors = "roygbv"
    sol = 0
    for w = input
        n = length(w)
        for len = 1:n
            for p = Iterators.product(fill(colors,len)...)
                p = join(p)
                if all(x -> equal(p,join(x)),Iterators.partition(w, len))
                    sol += len
                    @goto term
                end
            end
        end
        @label term
    end
    println(sol)
end

equal(a::String, b::String)::Bool = all(zip(a,b)) do (c1,c2)
    c1 == '?' || 
    c2 == '?' ||
    c1 == c2
end

@time main()