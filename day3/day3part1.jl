
function main()
    input = "day3/input.txt" |> readlines |> stack   
    sol = 0

    for j = axes(input, 2), i = axes(input, 1)
        input[i,j] == '#' || continue

        idxJ = findall(==('#'),@view input[i,j+1:end])
        isempty(idxJ) && continue

        idxI = findall(==('#'),@view input[i+1:end,j])
        isempty(idxI) && continue

        sol += count(==('#'),input[i+x,j+x] for x = intersect(idxI,idxJ))
    end

    println(sol)
end

main()