// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : PHP INTERFACE Template
// ---------------------------------------------------------

<?php

namespace {{*lua:vim.fn.expand("%:h"):gsub("/", "\\\\")*}};

class {{*class_name*}} {
    public int $id;
    public string $name;
}

// {{*cursor*}}
{{*end*}}