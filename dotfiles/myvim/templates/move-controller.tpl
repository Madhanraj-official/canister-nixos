// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : MOVE CONTROLLER Template
// ---------------------------------------------------------

module 0x1::{{*camel_case_file*}} {

    public fun add(a: u64, b: u64): u64 { a + b }

    struct {{*struct_name*}} has key, store { id: u64 }

// {{*cursor*}}
{{*end*}}