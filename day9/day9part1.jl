
TODO()
function main()::Nothing
    board = readlines("day9/input.txt") .|> collect
    n = size(board, 1)
    board = reshape(stack(board), n, :) .|> only



    println(cost(board))
end

const convs = (('|', 2), ('-', 3), ('F', 5), ('7', 7), ('L', 11), ('J', 13))

@inline @inbounds function cost(board::Matrix{Char})::BigInt
    sol = zeros(6)
    
    @simd for id = eachindex(convs)
        l,coste = convs[id]
        idx = findall(board .== l)
        for (i,j) = Tuple.(idx)
            c = 1 + (j-1) + big(i-1) * 1000
            sol[id] += c*coste
        end
    end

    return sum(sol)
end

@time main()