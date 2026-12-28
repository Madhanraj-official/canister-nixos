// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : JAVA MIDDLEWARE Template
// ---------------------------------------------------------

package {{*lua:vim.fn.expand("%:h"):gsub("/", ".")*}};

import java.util.List;
import java.util.Map;

public static int add(int a, int b) {
    return a + b;
}

public static int recursive(int n) {
    return n <= 1 ? 1 : n * recursive(n-1);
}

public record {{*record_name*}}(int id, String name) {}

public enum {{*enum_name*}} {
    ACTIVE, INACTIVE
}

// {{*cursor*}}
{{*end*}}