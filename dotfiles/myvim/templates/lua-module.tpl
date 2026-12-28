-- ---------------------------------------------------------
-- File        : {{*file_name*}}
-- Author      : {{*author*}}
-- Email       : {{*email*}}
-- Date        : {{*date*}}
-- Description : LUA MODULE Template
-- ---------------------------------------------------------

local io = require("io")

local {{*struct_name*}} = {
    id = 0,
    name = ""
}

local {{*class_name*}} = {}
{{*class_name*}}.__index = {{*class_name*}}

function {{*class_name*}}.new()
    return setmetatable({}, {{*class_name*}})
end

// {{*cursor*}}
{{*end*}}