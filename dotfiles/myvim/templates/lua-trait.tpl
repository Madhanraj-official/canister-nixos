-- ---------------------------------------------------------
-- File        : {{*file_name*}}
-- Author      : {{*author*}}
-- Email       : {{*email*}}
-- Date        : {{*date*}}
-- Description : LUA TRAIT Template
-- ---------------------------------------------------------

local io = require("io")

local {{*class_name*}} = {}
{{*class_name*}}.__index = {{*class_name*}}

function {{*class_name*}}.new()
    return setmetatable({}, {{*class_name*}})
end

// {{*cursor*}}
{{*end*}}