
function main()::Nothing
    lines = readlines("day8/input.txt")
    seed = strip(split(lines[1],":")[2])
    start = parse(Int,split(lines[2],":")[2]) 
        + 100000000000000
    lengt = parse(Int,split(lines[3],":")[2])

    n = length(seed)
    sol = map(start:start+lengt-1) do i
        while i > n
            m = i-n
            k = (isqrt(8m + 1) - 1) ÷ 2
            if k * (k+1) ÷ 2 < m 
                k += 1
            end
            j = m - k * (k-1) ÷ 2
            i = 2k - j 
        end 
        return seed[i]
    end

    println(join(sol))
end

@time main()