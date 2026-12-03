
f = "input"

waypoints = {'r', 'o', 'y', 'g', 'b', 'v'}
positions = {}

local function distance_to_next(current, target)
    local current_position = positions[current]
    local target_position = positions[target]

    return (#waypoints + target_position - current_position - 1) % #waypoints + 1
    --[[if target_position > current_position then
        return target_position - current_position
    else
        return target_position + (#waypoints - current_position)
    end
    --]]
end

occurrences = {}
local function create_occurrences(program)
    for i = 1, #waypoints do
        occurrences[waypoints[i]] = 0
    end
    for i = 1, #program do
        colour = string.sub(program, i, i)
        occurrences[colour] = occurrences[colour] + 1
    end
end

local function total_distance(program)
    local distance = 0
    local current = 'r'
    for i = 1, #program do
        target = string.sub(program, i, i)
        distance = distance + distance_to_next(current, target)
        current = target
    end
    print("Distance travelled: " .. distance)
end

local function furthest_choice(current, choices)
    if choices == nil or #choices < 1 then return end

    local max_distance = distance_to_next(current, choices[1])
    local max_choice = choices[1]
    local index = 1
    for i = 2, #choices do
        dist = distance_to_next(current, choices[i])
        if dist > max_distance then
            max_choice = choices[i]
            max_distance = dist
            index = i
        end
    end
    return max_choice, index
end

local function maximized_distance(program)
    local distance = 0
    local current = 'r'
    local choices = {}
    for colour, n in pairs(occurrences) do
        if n > 0 then table.insert(choices, colour) end
    end
    for i = 1, #choices do
        colour, index = furthest_choice(current, choices)
        n = occurrences[colour]
        distance = distance + distance_to_next(current, colour)
        distance = distance + #waypoints * (n - 1)
        current = colour
        table.remove(choices, index)
    end
    print("Maximized distance: " .. distance)
end

local function main()
    local program = io.open(f, "r"):read()
    create_occurrences(program)

    total_distance(program)
    maximized_distance(program)
end

for i = 1, #waypoints do
    positions[waypoints[i]] = i
end


main()
