
f = "input"

function button_concat(screen, num)
    if tonumber(screen) == 0 then
        return num
    else
        return screen .. num
    end
end

function button_mult(screen, num)
    return tostring(screen * num)
end

function button_div(screen, num)
    return tostring(math.floor(screen / num))
end

function button_replace(screen, a, b)
    return string.gsub(screen, a, b)
end

function button_bksp(screen)
    if #screen == 1 then return "0" end
    return string.sub(screen, 1, #screen - 1)
end

function button_oct(screen)
    return string.format("%o", screen)
end

function press_button(screen, button)
    local patterns = {
        replace = "(%d)%->(%d)",
        concat = "^(%d)$",
        mult = "%*(%d)",
        div = "/(%d)",
        bksp = "bksp",
        oct = "oct"
    }
    local new_screen = "0"
    for op, pattern in pairs(patterns) do
        local a, b = string.match(button, pattern)
        if a then
            if op == "replace" then
                new_screen = button_replace(screen, a, b)
            elseif op == "concat" then
                new_screen = button_concat(screen, a)
            elseif op == "mult" then
                new_screen = button_mult(screen, a)
            elseif op == "div" then
                new_screen = button_div(screen, a)
            elseif op == "bksp" then
                new_screen = button_bksp(screen)
            elseif op == "oct" then
                new_screen = button_oct(screen)
            end
            break
        end
    end
    return new_screen
end

function press_sequence(screen, ...)
    local new_screen = screen
    for _, button in ipairs({...}) do
        local outcome = press_button(new_screen, button)
        if #outcome > 4 then break end
        new_screen = outcome
    end
    return new_screen
end

function press_range3(buttons)
    local numset = {}
    for _, first in ipairs(buttons) do
        local screen = press_sequence("0", first)
        numset[tonumber(screen)] = 1
        for _, second in ipairs(buttons) do
            local screen = press_sequence("0", first, second)
            numset[tonumber(screen)] = 1
            for _, third in ipairs(buttons) do
                local screen = press_sequence("0", first, second, third)
                numset[tonumber(screen)] = 1
            end
        end
    end
    local total = 0
    for num in pairs(numset) do
        total = total + num
    end
    print(total)
end

function press_range4(buttons)
    local numset = {}
    for _, first in ipairs(buttons) do
        local screen = press_sequence("0", first)
        numset[tonumber(screen)] = 1
        for _, second in ipairs(buttons) do
            local screen = press_sequence("0", first, second)
            numset[tonumber(screen)] = 1
            for _, third in ipairs(buttons) do
                local screen = press_sequence("0", first, second, third)
                numset[tonumber(screen)] = 1
                for _, fourth in ipairs(buttons) do
                    local screen = press_sequence("0", first, second, third, fourth)
                    numset[tonumber(screen)] = 1
                end
            end
        end
    end
    local total = 0
    for num in pairs(numset) do
        total = total + num
    end
    print("Total (max length 3 combinations): " .. total)
end

function next_press(buttons, numset, screen, depth)
    local new_screen = screen
    for _, button in ipairs(buttons) do
        new_screen = press_button(screen, button)
        if not numset[tonumber(new_screen)] then
            if #new_screen < 5 and new_screen ~= "0" and new_screen ~= screen then
                numset[tonumber(new_screen)] = 1
                next_press(buttons, numset, new_screen, depth + 1)
            end
        end
    end
end

function all_combinations(buttons)
    local numset = {}
    local depth = 1
    local total = 0
    for _, button in ipairs(buttons) do
        next_press(buttons, numset, "0", 1)
    end
    for num in pairs(numset) do
        total = total + num
    end
    print("Total (all combinations): " .. total)
end

function main()
    local input = io.open(f):read("*a")
    local buttons = {}
    for button in string.gmatch(input, "%b[]") do
        local button_text = button:sub(2, #button - 1)
        table.insert(buttons, button_text)
    end
    press_range3(buttons)
    all_combinations(buttons)
end

main()
