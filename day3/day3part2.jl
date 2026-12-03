
function main()
    input = "day3/input.txt" |> readlines |> stack   
    sol = 0

    for j = axes(input, 2), i = axes(input, 1)
        input[i,j] == '#' || continue

        idxs = findall(==('#'), @view input[begin:i-1, begin:j])
        isempty(idxs) && continue

        for (x,y) = Tuple.(idxs)
            xd = i-x 
            yd = j-y 
            # lados girados 
            c = (i - yd, j + xd)
            d = (x - yd, y + xd)

            checkbounds(Bool, input, c...) && checkbounds(Bool, input, d...) || continue

            input[c...] == '#' && input[d...] == '#' && (sol += 1)
        end
    end

    println(sol)
end

main()