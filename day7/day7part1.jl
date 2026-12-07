
function main()::Nothing
    lines = "day7/input.txt" |> readlines |> x -> map(x) do l
        for (rule, action) ∈ RULES
            m = match(rule,l)
            m !== nothing && return action(m)
        end
    end

    G = Dict{String,CartesianIndex}()

    # Primero los que sabemos posicion
    lines |> filter(x -> x.tipo === :exact) |> x -> foreach(x) do x
        G[x.X] = CartesianIndex(x.x,x.y)
    end

    not_known = filter(x -> x.tipo !== :exact,lines)

    while !haskey(G,"SHOVEL")
        f = popfirst!(not_known)
        if f.tipo === :relative
            !haskey(G,f.X) && !haskey(G,f.Y) && (push!(not_known,f); continue)
            haskey(G,f.X) && haskey(G,f.Y) && continue
            if haskey(G,f.X)
                G[f.Y] = G[f.X] + CartesianIndex(f.x,f.y)
            else
                G[f.X] = G[f.Y] - CartesianIndex(f.x,f.y)
            end
        else 
            c = count((haskey(G,f.X), haskey(G,f.Y) ,haskey(G,f.Z)))
            c < 2 && (push!(not_known,f); continue)
            c == 3 && continue
            if haskey(G,f.X) && haskey(G,f.Y)
                G[f.Z] = G[f.Y] + (G[f.Y] - G[f.X])
            elseif haskey(G,f.Y) && haskey(G,f.Z)
                G[f.X] = G[f.Y] + (G[f.Y] - G[f.Z])
            else 
                G[f.Y] = CartesianIndex(Tuple(G[f.X] + G[f.Z]) .÷ 2)
            end
        end
    end

    println(join(Tuple(G["SHOVEL"]),","))
end

const RULES = (
    r"(\w+) is at (\d+),(\d+)" => m -> (tipo=:exact, X=m[1], x=parse(Int, m[2]), y=parse(Int, m[3])),
    r"(\w+) is ([+-]\d+),([+-]\d+) from (\w+)" => m -> (tipo=:relative, Y=m[1], x=parse(Int, m[2]), y=parse(Int, m[3]), X=m[4]),
    r"(\w+) is between (\w+) and (\w+)" => m -> (tipo=:between, Y=m[1], X=m[2], Z=m[3]), # Cambio el orden para que sea X Y Z
)

@time main()