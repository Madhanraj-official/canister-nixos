// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : GO TEST Template
// ---------------------------------------------------------

package {{*lua:vim.fn.expand("%:h:t")*}}

import "fmt"

func TestAdd() {
    if add(2, 2) != 4 {
        panic("failed")
    }
}

// {{*cursor*}}
{{*end*}}