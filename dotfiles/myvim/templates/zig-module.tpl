// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : ZIG MODULE Template
// ---------------------------------------------------------

const std = @import("std");

const {{*struct_name*}} = struct {
    id: u32,
    name: []const u8,
};

const Shape = struct {
    area_fn: *const fn() f64
};

// {{*cursor*}}
{{*end*}}