// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : GO MIDDLEWARE Template
// ---------------------------------------------------------

package {{*lua:vim.fn.expand("%:h:t")*}}

import "fmt"

func add(a, b int) int {
    return a + b
}

func recursive(n int) int {
    if n <= 1 { return 1 }
    return n * recursive(n-1)
}

type {{*struct_name*}} struct {
    ID   int
    Name string
}

// {{*cursor*}}
{{*end*}}