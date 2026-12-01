function main()
    input = parse.(Int,readlines("./day1/input.txt"))
    d = Dict{Int,Int}()
    foreach(input) do num
        d[num] = get(d, num, 0) + 1
    end
    nums = sort(unique(input),by=x -> d[x],rev=true)
    res = reduce(*,first(nums,3))
    println(res)
end

main()