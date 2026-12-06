using LinearAlgebra: diagind

function main()::Nothing
    lines = readlines("day6/input.txt") .|> x -> split(x, ['-', ',']) .|> x -> parse.(Int, x)

    G = Dict{Int,Vector{Int}}()
    for l = lines
        u, rest... = l
        append!(get!(Vector{Int}, G, u), rest)
        foreach(v -> push!(get!(Vector{Int}, G, v), u), rest)
    end

    vertices, D = floyd(G)

    ecc = vec(maximum(D, dims=2))
    center = argmin(ecc)

    println(vertices[center])
end

function floyd(G::Dict{Int,Vector{Int}})::Tuple{Vector{Int},Matrix{Int}}
    vertices = sort!(collect(keys(G)))
    n = length(vertices)
    idx = Dict(v => i for (i, v) = enumerate(vertices))
    INF = 10^9

    D = fill(INF, n, n)
    for (v, nbrs) = G
        D[idx[v], map(u -> idx[u], nbrs)] .= 1
    end
    D[diagind(D)] .= 0

    @inbounds for k = 1:n, j = 1:n
        dkj = D[k, j]
        dkj == INF && continue
        D[1:n, j] .= min.(view(D, 1:n, j), view(D, 1:n, k) .+ dkj)
    end

    return vertices, D
end

@time main()