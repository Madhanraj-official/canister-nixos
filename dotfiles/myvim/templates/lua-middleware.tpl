-- ---------------------------------------------------------
-- File        : {{*file_name*}}
-- Author      : {{*author*}}
-- Email       : {{*email*}}
-- Date        : {{*date*}}
-- Description : LUA MIDDLEWARE Template
-- ---------------------------------------------------------

local io = require("io")

local function add(a, b)
    return a + b
end

local function recursive(n)
    return n <= 1 and 1 or n * recursive(n-1)
end

local {{*struct_name*}} = {
    id = 0,
    name = ""
}

// {{*cursor*}}
{{*end*}}