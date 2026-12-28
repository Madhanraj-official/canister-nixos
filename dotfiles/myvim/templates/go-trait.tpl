// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : GO TRAIT Template
// ---------------------------------------------------------

package {{*lua:vim.fn.expand("%:h:t")*}}

import "fmt"

type {{*interface_name*}} interface {
    Execute() error
}

// {{*cursor*}}
{{*end*}}