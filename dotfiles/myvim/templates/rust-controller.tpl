/// ---------------------------------------------------------
/// File        : {{*file_name*}}
/// Author      : {{*author*}}
/// Email       : {{*email*}}
/// Date        : {{*date*}}
/// Description : RUST CONTROLLER Template
/// ---------------------------------------------------------

use std::collections::HashMap;
use std::sync::Arc;

pub fn add(a: i32, b: i32) -> i32 {
    a + b
}

pub fn recursive(n: u64) -> u64 {
    if n <= 1 { 1 } else { n * recursive(n-1) }
}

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