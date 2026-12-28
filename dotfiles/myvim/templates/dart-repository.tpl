// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : DART REPOSITORY Template
// ---------------------------------------------------------

import 'dart:math';

int add(int a, int b) => a + b;
int recursive(int n) => n <= 1 ? 1 : n * recursive(n-1);

class {{*struct_name*}} {
    int id;
    String name;
    {{*struct_name*}}(this.id, this.name);
}

// {{*cursor*}}
{{*end*}}