// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : JAVA TEST Template
// ---------------------------------------------------------

package {{*lua:vim.fn.expand("%:h"):gsub("/", ".")*}};

import java.util.List;
import java.util.Map;

public static void test() {
    assert add(2, 2) == 4;
}

// {{*cursor*}}
{{*end*}}