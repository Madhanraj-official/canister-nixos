-- ---------------------------------------------------------
-- File        : {{*file_name*}}
-- Author      : {{*author*}}
-- Email       : {{*email*}}
-- Date        : {{*date*}}
-- Description : HASKELL MIDDLEWARE Template
-- ---------------------------------------------------------

module {{*camel_case_file*}} where
import Data.List

add a b = a + b
recursive n = if n <= 1 then 1 else n * recursive (n-1)

data {{*struct_name*}} = {{*struct_name*}} Int String

// {{*cursor*}}
{{*end*}}