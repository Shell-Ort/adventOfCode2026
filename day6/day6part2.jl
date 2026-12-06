function main()::Nothing
    lines = readlines("day6/input.txt") .|> x -> split(x,['-',',']) .|> x -> parse.(Int,x)

    G = Dict{Int,Vector{Int}}()
    for l = lines
        u, rest... = l
        append!(get!(Vector{Int}, G, u), rest)
        foreach(v -> push!(get!(Vector{Int}, G, v), u), rest)
    end

    n = isqrt(length(G))
    corners = [v for (v, nbrs) = G if length(nbrs) == 2]
    dA = bfs(G, first(corners))
    dB = bfs(G, corners[findfirst(c -> dA[c] == n - 1, corners)])

    pos(v) = ((dA[v] + dB[v] - (n - 1)) ÷ 2, (dA[v] - dB[v] + (n - 1)) ÷ 2)

    anchors = Dict(1 => (47, 30), 2 => (29, 59), 3 => (56, 35))

    sol = []
    for swap = (false, true), sx = (1, -1), sy = (1, -1)
        T(p) = swap ? (sx * p[2], sy * p[1]) : (sx * p[1], sy * p[2])
        off = anchors[1] .- T(pos(1))
        f(v) = T(pos(v)) .+ off
        all(f(k) == q for (k, q) = anchors) && (sol = f(2026); break)
    end

    println(join(sol, ","))
end

function bfs(G::Dict{Int,Vector{Int}}, s::Int)::Dict{Int,Int}
    D = Dict(s => 0)
    Q = [s]
    while !isempty(Q)
        u = popfirst!(Q)
        for v = G[u]
            haskey(D, v) && continue
            D[v] = D[u] + 1
            push!(Q, v)
        end
    end
    return D
end

@time main()