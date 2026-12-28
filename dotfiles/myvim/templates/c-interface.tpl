// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : C INTERFACE Template
// ---------------------------------------------------------

#include <stdio.h>
#include <stdlib.h>
#include <stdbool.h>

typedef struct {
    int id;
    const char* name;
} {{*struct_name*}};

typedef enum {
    STATUS_READY,
    STATUS_RUNNING,
    STATUS_FAILED
} {{*enum_name*}};

// {{*cursor*}}
{{*end*}}