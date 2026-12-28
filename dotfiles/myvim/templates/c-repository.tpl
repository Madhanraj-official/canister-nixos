// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : C REPOSITORY Template
// ---------------------------------------------------------

#include <stdio.h>
#include <stdlib.h>
#include <stdbool.h>

int add(int a, int b) {
    return a + b;
}

int recursive(int n) {
    if (n <= 1) return 1;
    return n * recursive(n - 1);
}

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