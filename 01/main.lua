
local f = "input"

function copy_keys_to_array(from)
    local array = {}
    for key in pairs(from) do
	table.insert(array, key)
    end
    return array
end

function main()
    local freqs = {}
    for line in io.lines(f) do
	if freqs[line] then
	    freqs[line] = freqs[line] + 1
	else
	    freqs[line] = 1
	end
    end

    local ids = copy_keys_to_array(freqs)
    table.sort(ids, function(a, b) return freqs[a] > freqs[b] end)

    local mo_result = 1
    for i = 1, 3 do
	mo_result = mo_result * ids[i]
    end
    print(mo_result)

    local lo_result = 1
    for i = #ids, #ids - 2, -1 do
	lo_result = lo_result * ids[i]
    end
    print(lo_result)
end

main()
