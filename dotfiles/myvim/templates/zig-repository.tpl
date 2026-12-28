// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : ZIG REPOSITORY Template
// ---------------------------------------------------------

const std = @import("std");

fn add(a: i32, b: i32) i32 {
    return a + b;
}

fn recursive(n: u32) u32 {
    if (n <= 1) return 1;
    return n * recursive(n-1);
}

const {{*struct_name*}} = struct {
    id: u32,
    name: []const u8,
};

// {{*cursor*}}
{{*end*}}