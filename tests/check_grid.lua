-- Usage: luajit tests/check_grid.lua path/to/installed/UI.MENU iwdee|bgee|bg2ee|eet
-- Exercise the installed Lua and grid expressions without a game renderer.
local file = assert(io.open(arg[1], 'rb'))
local menu = file:read('*a')
file:close()
local function section(first, last)
    local a = assert(menu:find(first, 1, true))
    local b = assert(menu:find(last, a + #first, true))
    return menu:sub(a, b - 1)
end
local function run(code)
    assert(loadstring(code))()
end
run(section('function rgGetGameEnginePortraits()', 'function rgIsNthNumber('))
run(section('do\n  local thumbnails = {', 'function rgGetPortraitList(gender)'))
local grid = section("name 'CHARGEN_GENDER'", 'function rgGetPortraitList(gender)')
local cells = {}
for expr in grid:gmatch('bitmap lua "(sipGridThumbnail%([^"]+%))"') do
    cells[#cells+1] = assert(loadstring('return ' .. expr))
end
assert(#cells == 20)
for _, value in ipairs({'DMC_L','MAN1L','SIPM001M','SIPM001T','SIPF161L','SIPM213L',
                         'SIPM000L','OTHER01L','',false}) do
    assert(sipGridThumbnail(value) == value)
end
assert(sipGridThumbnail(nil) == nil)
assert(sipGridThumbnail('sipm001l') == 'SIPM001T')
local total = 0
local engines = {iwdee = {3}, bgee = {0, 1}, bg2ee = {2}, eet = {4}}
for _, engine in ipairs(assert(engines[arg[2]], 'Specify the installed game')) do
    rgGameEngine = engine
    rgGetGameEnginePortraits()
    rgMalePortraitList, rgFemalePortraitList = {}, {}
    local lists = {rgMalePortraitList, rgFemalePortraitList}
    for _, entry in ipairs(portraits) do
        table.insert(lists[entry[2]], entry[1] .. 'L')
    end
    for _, gender in ipairs({1, 2, 1, 2, 2, 1}) do
        local list = lists[gender]
        local count = 0
        for row = 1, #list, 10 do
            rowNumber = row
            for col = 1, 10 do
                local index = row+col-1
                local name = list[index]
                local result = cells[(gender-1)*10+col]()
                if name and name:match('^SIP[MF]%d%d%dL$') then
                    count = count+1
                    local base = string.format('SIP%s%03d', gender == 1 and 'M' or 'F', count)
                    assert(name == base .. 'L' and result == base .. 'T')
                else
                    assert(result == name)
                end
                assert(list[index] == name)
                total = total+1
            end
        end
        assert(count == (gender == 1 and 212 or 160))
    end
end
print('Passed ' .. total .. ' cell evaluations including gender changes and empty cells')
