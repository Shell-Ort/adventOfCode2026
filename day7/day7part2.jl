function main()::Nothing
    lines = "day7/input.txt" |> readlines |> x -> map(x) do l
        for (rule, action) ∈ RULES
            m = match(rule, l)
            m !== nothing && return action(m)
        end
    end

    G = Dict{String,CartesianIndex}()

    # Primero los que sabemos posicion
    lines |> filter(x -> x.tipo === :exact) |> x -> foreach(x) do x
        G[x.X] = CartesianIndex(x.x, x.y)
    end

    not_known = filter(x -> x.tipo !== :exact, lines)

    sin_avance = 0
    while !haskey(G, "X")
        sin_avance > length(not_known) && (resolver_sistema!(G, not_known); break)
        f = popfirst!(not_known)
        if f.tipo === :relative
            !haskey(G, f.X) && !haskey(G, f.Y) && (push!(not_known, f); sin_avance += 1; continue)
            haskey(G, f.X) && haskey(G, f.Y) && continue
            if haskey(G, f.X)
                G[f.Y] = G[f.X] + CartesianIndex(f.x, f.y)
            else
                G[f.X] = G[f.Y] - CartesianIndex(f.x, f.y)
            end
        else
            c = count((haskey(G, f.X), haskey(G, f.Y), haskey(G, f.Z)))
            c < 2 && (push!(not_known, f); sin_avance += 1; continue)
            c == 3 && continue
            if haskey(G, f.X) && haskey(G, f.Y)
                G[f.Z] = G[f.Y] + (G[f.Y] - G[f.X])
            elseif haskey(G, f.Y) && haskey(G, f.Z)
                G[f.X] = G[f.Y] + (G[f.Y] - G[f.Z])
            else
                G[f.Y] = CartesianIndex(Tuple(G[f.X] + G[f.Z]) .÷ 2)
            end
        end
        sin_avance = 0
    end

    println(join(Tuple(G["X"]), ","))
end

function resolver_sistema!(G, pend)
    nombres(f) = f.tipo === :relative ? (f.Y, f.X) : (f.Y, f.X, f.Z)
    vars = unique(n for f = pend for n = nombres(f) if !haskey(G, n))

    idx = Dict(v => i for (i, v) = enumerate(vars))

    A = zeros(length(pend), length(vars))
    B = zeros(length(pend), 2)

    for (r, f) = enumerate(pend)
        terms, rhs = f.tipo === :relative ?
                     (((f.Y, 1.0), (f.X, -1.0)), Float64[f.x, f.y]) :
                     (((f.Y, 2.0), (f.X, -1.0), (f.Z, -1.0)), [0.0, 0.0])
        for (n, c) = terms
            haskey(idx, n) ? (A[r, idx[n]] += c) : (rhs .-= c .* Tuple(G[n]))
        end
        B[r, :] = rhs
    end

    S = A \ B
    for (v, i) = idx
        G[v] = CartesianIndex(round.(Int, S[i, :])...)
    end
end

const RULES = (
    r"(\w+) is at (\d+),(\d+)" => m -> (tipo=:exact, X=m[1], x=parse(Int, m[2]), y=parse(Int, m[3])),
    r"(\w+) is ([+-]\d+),([+-]\d+) from (\w+)" => m -> (tipo=:relative, Y=m[1], x=parse(Int, m[2]), y=parse(Int, m[3]), X=m[4]),
    r"(\w+) is between (\w+) and (\w+)" => m -> (tipo=:between, Y=m[1], X=m[2], Z=m[3]), # Cambio el orden para que sea X Y Z
)

@time main()