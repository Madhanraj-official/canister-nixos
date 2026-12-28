// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : KOTLIN MIDDLEWARE Template
// ---------------------------------------------------------

package {{*lua:vim.fn.expand("%:h"):gsub("/", ".")*}}

import java.util.*

fun add(a: Int, b: Int): Int = a + b

fun recursive(n: Int): Int = if (n <= 1) 1 else n * recursive(n-1)

data class {{*struct_name*}}(val id: Int, val name: String)

// {{*cursor*}}
{{*end*}}