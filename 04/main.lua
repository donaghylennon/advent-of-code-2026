
f = "input"

function parse_line(line)
    local sequence = {}
    for i = 1, #line do
        table.insert(sequence, line:sub(i, i))
    end
    return sequence
end

function parse_merge(file)
    local sequence = {}
    for i = 1, #file do
        c = file:sub(i, i)
        if c ~= '\n' then
            table.insert(sequence, c)
        end
    end
    return sequence
end

function viable_length(n, sequence)
    local sub_sequence = {}
    local nsubs = math.ceil(#sequence / n)
    for i = 1, n do
        local candidate = '?'
        for j = 1, nsubs do
            local c = sequence[(j-1)*n + i]
            if c and c ~= '?' then
                if candidate == '?' or candidate == c then
                    candidate = c
                else
                    return false
                end
            end
        end
        sub_sequence[i] = candidate
    end
    return true
end

function min_instructions(sequence)
    local char_set = {}
    for _, v in ipairs(sequence) do
        if v ~= '?' then
            char_set[v] = 1
        end
    end
    local legible = {}
    for k, _ in pairs(char_set) do table.insert(legible, k) end
    local min_len = #legible > 0 and #legible or 1
    local len = min_len
    local viable = false
    while not viable do
        viable = viable_length(len, sequence)
        if not viable then len = len + 1 end
    end
    return len
end

function total_by_line()
    local total_instructions = 0
    for line in io.lines(f) do
        local sequence = parse_line(line)
        local len = min_instructions(sequence)
        total_instructions = total_instructions + len
    end
    print("Total required instructions: " .. total_instructions)
end

function total_merged()
    local file = io.open(f):read("*a")
    local sequence = parse_merge(file)
    local total_instructions = min_instructions(sequence)
    print("Total required instructions (merged): " .. total_instructions)
end

function main()
    total_by_line()
    total_merged()
end

main()
