// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : KOTLIN MODULE Template
// ---------------------------------------------------------

package {{*lua:vim.fn.expand("%:h"):gsub("/", ".")*}}

import java.util.*

data class {{*struct_name*}}(val id: Int, val name: String)

class {{*class_name*}} {
    init {
        // {{*cursor*}}
    }
}

// {{*cursor*}}
{{*end*}}