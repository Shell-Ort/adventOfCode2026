using DataStructures

function (@main)()
    input = readlines("day10/input.txt")
    bloqs = [String[]]
    for i = input
        length(i) == 0 ? push!(bloqs, String[]) : push!(bloqs[end], i)
    end
    filter!(!isempty, bloqs)
    bloqs = [stack(collect.(b); dims=1) for b = bloqs]
    sol = reduce(*,exploracion_individual.(bloqs))
    println(sol)
end

const INF = typemax(Int)
const DIRS = (CartesianIndex(-1, 0), CartesianIndex(1, 0), CartesianIndex(0, -1), CartesianIndex(0, 1))

function exploracion_individual(bloq::Matrix{Char})::Int
    d = distancias(bloq)
    h(s) = maximum(p -> d[p], s)

    ini = findall(bloq .== '@')

    g = Dict(ini => 0)
    pq = PriorityQueue{Vector{CartesianIndex{2}},Int}()
    pq[ini] = h(ini)

    while true
        s = dequeue!(pq)
        c = g[s]
        h(s) == 0 && return c 
        for dir = DIRS
            n = ifelse.(bloq[s .+ dir] .== '#', s, s .+ dir)
            n == s && continue
            hn = h(n)
            hn == INF && continue
            if c + 1 < get(g, n, INF)
                g[n] = c + 1
                pq[n] = c + 1 + hn
            end
        end
    end
end

function distancias(bloq::Matrix{Char})::Matrix{Int}
    d = fill(INF, size(bloq))
    q = findall(bloq .== 'S')
    d[q] .= 0

    for p = q
        for dir = DIRS
            n = p + dir
            (checkbounds(Bool, bloq, n) && bloq[n] != '#' && d[n] == INF) || continue
            d[n] = d[p] + 1
            push!(q, n)
        end
    end
    return d
end

@time main()