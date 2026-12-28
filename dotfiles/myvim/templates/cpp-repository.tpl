// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : CPP REPOSITORY Template
// ---------------------------------------------------------

#include <iostream>
#include <vector>
#include <string>
#include <memory>

template<typename T>
T add(T a, T b) {
    return a + b;
}

int recursive(int n) {
    if (n <= 1) return 1;
    return n * recursive(n - 1);
}

struct {{*struct_name*}} {
    int id;
    std::string name;
};

enum class {{*enum_name*}} {
    Ready,
    Running,
    Failed
};

// {{*cursor*}}
{{*end*}}