// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : KOTLIN TEST Template
// ---------------------------------------------------------

package {{*lua:vim.fn.expand("%:h"):gsub("/", ".")*}}

import java.util.*

fun test() {
    assert(add(2, 2) == 4)
}

// {{*cursor*}}
{{*end*}}