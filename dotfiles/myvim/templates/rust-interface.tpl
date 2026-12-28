/// ---------------------------------------------------------
/// File        : {{*file_name*}}
/// Author      : {{*author*}}
/// Email       : {{*email*}}
/// Date        : {{*date*}}
/// Description : RUST INTERFACE Template
/// ---------------------------------------------------------

use std::collections::HashMap;
use std::sync::Arc;

pub struct {{*struct_name*}} {
    pub id: u64,
    pub name: String,
}

pub enum {{*enum_name*}} {
    Active,
    Inactive,
}

// {{*cursor*}}
{{*end*}}