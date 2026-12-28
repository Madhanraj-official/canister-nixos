// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : PHP SINGLETON Template
// ---------------------------------------------------------

<?php

namespace {{*lua:vim.fn.expand("%:h"):gsub("/", "\\\\")*}};

function add(int $a, int $b): int {
    return $a + $b;
}

class {{*class_name*}} {
    public int $id;
    public string $name;
}

// {{*cursor*}}
{{*end*}}