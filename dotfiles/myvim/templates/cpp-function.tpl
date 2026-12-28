// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : CPP FUNCTION Template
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

// {{*cursor*}}
{{*end*}}