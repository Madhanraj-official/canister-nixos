// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : PHP MODULE Template
// ---------------------------------------------------------

<?php

namespace {{*lua:vim.fn.expand("%:h"):gsub("/", "\\\\")*}};

class {{*class_name*}} {
    public int $id;
    public string $name;
}

class {{*class_name*}} {
    // {{*cursor*}}
}

// {{*cursor*}}
{{*end*}}