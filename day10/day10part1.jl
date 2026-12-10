function (@main)()
    input = readlines("day10/input.txt")
    bloqs = [String[]]
    for i = input
        if length(i) == 0
            push!(bloqs, String[])
        else
            push!(bloqs[end], i)
        end
    end
    filter!(!isempty, bloqs)
    bloqs = [stack(collect.(b); dims=1) for b = bloqs]
    sol = 1
    for bloq = bloqs
        sol *= reduce(+, exploracion_individual.(findall(bloq .== '@'), Ref(bloq)))
    end
    println(sol)
end


const INF = typemax(Int)
const DIRS = (CartesianIndex(-1, 0), CartesianIndex(1, 0), CartesianIndex(0, -1), CartesianIndex(0, 1))

function exploracion_individual(posIni::CartesianIndex{2}, bloq::Matrix{Char})::Int
    expl = push!(Set{CartesianIndex{2}}(),posIni)
    q = [posIni => 0]
    while true
        f, c = popfirst!(q)
        bloq[f] == 'S' && return c
        for i = DIRS
            idx = f + i
            idx in expl && continue
            bloq[idx] != '#' && (push!(q, idx => c+1); push!(expl,idx))
        end
    end
end

@time main()