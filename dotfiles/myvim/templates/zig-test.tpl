// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : ZIG TEST Template
// ---------------------------------------------------------

const std = @import("std");

test "add" {
    try std.testing.expect(add(2, 2) == 4);
}

// {{*cursor*}}
{{*end*}}