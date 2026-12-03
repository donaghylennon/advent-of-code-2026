
f = "input"

function parse_grid(lines)
    grid = {}
    for i = 1, #lines do
        grid[i] = {}
        local line = lines[i]
        for j = 1, #line do
            grid[i][j] = line:sub(j, j)
        end
    end
    return grid
end

function num_squares_from(y, x, grid)
    count = 0
    n = #grid
    for size = 1, n - math.max(y, x) do
        present = grid[y + size][x] == '#' and grid[y][x + size] == '#' and grid[y + size][x + size] == '#'
        if present then
            count = count + 1
        end
    end
    return count
end

function num_rotated_from(y, x, grid)
    --[[ for larger squares, at least more than size = 1, you can rotate the size - 1
         times before ending up with the original square
    --]]
    count = 0
    n = #grid
    for size = 1, n - math.max(y, x) do
        for rotation = 0, size - 1 do
            -- no guard as indexing invalid position returns nil and comparison fails
            present = grid [y][x + rotation] == '#' and grid[y + size - rotation][x] == '#' and grid[y + rotation][x + size] == '#' and grid[y + size][x + size - rotation] == '#'
            if present then
                count = count + 1
            end
        end
    end
    return count
end

function num_squares(grid)
    count = 0
    for i = 1, #grid do
        for j = 1, #grid do
            if grid[i][j] == '#' then
                count = count + num_squares_from(i, j, grid)
            end
        end
    end
    print("Squares: " .. count)
end

function num_squares_rotated(grid)
    count = 0
    for i = 1, #grid do
        for j = 1, #grid do
            count = count + num_rotated_from(i, j, grid)
        end
    end
    print("Squares w/ rotated: " .. count)
end

function main()
    local lines = {}
    for line in io.lines(f) do table.insert(lines, line) end
    grid = parse_grid(lines)

    num_squares(grid)
    num_squares_rotated(grid)
end

main()
