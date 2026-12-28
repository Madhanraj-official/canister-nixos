// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : PHP TEST Template
// ---------------------------------------------------------

<?php

namespace {{*lua:vim.fn.expand("%:h"):gsub("/", "\\\\")*}};

assert(add(2, 2) == 4);

// {{*cursor*}}
{{*end*}}