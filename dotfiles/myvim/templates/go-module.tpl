// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : GO MODULE Template
// ---------------------------------------------------------

package {{*lua:vim.fn.expand("%:h:t")*}}

import "fmt"

type {{*struct_name*}} struct {
    ID   int
    Name string
}

type {{*interface_name*}} interface {
    Execute() error
}

// {{*cursor*}}
{{*end*}}