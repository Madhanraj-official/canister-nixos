// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : SWIFT REPOSITORY Template
// ---------------------------------------------------------

import Foundation

func add(a: Int, b: Int) -> Int {
    return a + b
}

func recursive(n: Int) -> Int {
    return n <= 1 ? 1 : n * recursive(n-1)
}

struct {{*struct_name*}} {
    let id: Int
    let name: String
}

// {{*cursor*}}
{{*end*}}