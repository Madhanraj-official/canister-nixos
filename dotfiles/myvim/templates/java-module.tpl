// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : JAVA MODULE Template
// ---------------------------------------------------------

package {{*lua:vim.fn.expand("%:h"):gsub("/", ".")*}};

import java.util.List;
import java.util.Map;

public record {{*record_name*}}(int id, String name) {}

public enum {{*enum_name*}} {
    ACTIVE, INACTIVE
}

public class {{*class_name*}} {
    public {{*class_name*}}() {
        // {{*cursor*}}
    }
}

// {{*cursor*}}
{{*end*}}