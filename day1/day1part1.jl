function main()
    input = parse.(Int,readlines("./day1/input.txt"))
    d = Dict{Int,Int}()
    for num = input
        d[num] = get(d, num, 0) + 1
    end
    nums = partialsort(collect(keys(d)),1:3;by=x -> d[x],rev=true)
    println(prod(nums))
end

main()