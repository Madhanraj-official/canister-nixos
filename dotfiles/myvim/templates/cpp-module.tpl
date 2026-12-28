// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : CPP MODULE Template
// ---------------------------------------------------------

#include <iostream>
#include <vector>
#include <string>
#include <memory>

struct {{*struct_name*}} {
    int id;
    std::string name;
};

enum class {{*enum_name*}} {
    Ready,
    Running,
    Failed
};

class {{*class_name*}} {
public:
    {{*class_name*}}() = default;
    virtual ~{{*class_name*}}() = default;
    // {{*cursor*}}
};

// {{*cursor*}}
{{*end*}}