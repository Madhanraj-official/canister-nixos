// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : C CLASS Template
// ---------------------------------------------------------

#include <stdio.h>
#include <stdlib.h>
#include <stdbool.h>

// C OOP Simulation via Function Pointers
typedef struct {{*class_name*}} {
    int value;
    void (*execute)(struct {{*class_name*}}* self);
} {{*class_name*}};

// {{*cursor*}}
{{*end*}}