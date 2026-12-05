
function main()::Nothing
    buttons = readline("day5/input.txt") |> split .|> join |> x -> map(x) do b
        for (regla, accion) = RULES
            m = match(regla, b)
            m !== nothing && return accion(m)
        end
    end
    res = Set{Int}()
    rec!(res, buttons)
    println(sum(res))
end

const RULES = (
    r"\[(\d+)\]" => m -> (tipo=:num, num=parse(Int, m[1])),
    r"\[\*(\d+)\]" => m -> (tipo=:astnum, num=parse(Int, m[1])),
    r"\[\/(\d+)\]" => m -> (tipo=:divnum, num=parse(Int, m[1])),
    r"\[(\d+)->(\d+)\]" => m -> (tipo=:twonum, a=m[1], b=m[2]),
    r"\[oct\]" => m -> (tipo=:oct,),
    r"\[bksp\]" => m -> (tipo=:bksp,),
)

function rec!(res::Set{Int}, buttons::Vector, act::Int=0, prof::Int=0; profMax::Int=3)::Nothing
    push!(res, act)
    prof >= profMax && return

    for b = buttons
        aux = act
        if b.tipo == :num
            aux = aux*10 + b.num
        elseif b.tipo == :astnum
            aux *= b.num
        elseif b.tipo == :divnum
            aux ÷= b.num
        elseif b.tipo == :twonum
            aux = parse(Int, replace(string(aux), b.a => b.b))
        elseif b.tipo == :oct
            aux = parse(Int, string(aux, base=8))
        elseif b.tipo == :bksp
            aux = aux < 10 ? 0 : parse(Int, string(aux)[begin:(end-1)])
        end
        rec!(res, buttons, aux, prof+1)
    end
end

@time main()