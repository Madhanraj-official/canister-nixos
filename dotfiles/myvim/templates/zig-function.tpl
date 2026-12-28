// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : ZIG FUNCTION Template
// ---------------------------------------------------------

const std = @import("std");

fn add(a: i32, b: i32) i32 {
    return a + b;
}

fn recursive(n: u32) u32 {
    if (n <= 1) return 1;
    return n * recursive(n-1);
}

// {{*cursor*}}
{{*end*}}