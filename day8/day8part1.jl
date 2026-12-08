
function main()::Nothing
    lines = readlines("day8/input.txt")
    seed = strip(split(lines[1],":")[2])
    start = parse(Int,split(lines[2],":")[2])
    lengt = parse(Int,split(lines[3],":")[2])

    pos = 1
    while length(seed) < start + lengt
        seed = seed * reverse(seed[pos:pos+pos-1])
        pos += 1
    end

    println(seed[start:start+lengt-1])
end

@time main()