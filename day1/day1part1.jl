using StatsBase: countmap

function main()
    input = parse.(Int,readlines("./day1/input.txt"))
    d = countmap(input)
    nums = partialsort(collect(keys(d)),1:3;by=x -> d[x],rev=true)
    println(prod(nums))
end

main()