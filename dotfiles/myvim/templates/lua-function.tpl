-- ---------------------------------------------------------
-- File        : {{*file_name*}}
-- Author      : {{*author*}}
-- Email       : {{*email*}}
-- Date        : {{*date*}}
-- Description : LUA FUNCTION Template
-- ---------------------------------------------------------

local io = require("io")

local function add(a, b)
    return a + b
end

local function recursive(n)
    return n <= 1 and 1 or n * recursive(n-1)
end

// {{*cursor*}}
{{*end*}}