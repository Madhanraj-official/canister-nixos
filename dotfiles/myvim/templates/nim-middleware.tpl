# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : NIM MIDDLEWARE Template
# ---------------------------------------------------------

import strutils

proc add(a, b: int): int = a + b

type {{*struct_name*}} = object
  id: int
  name: string

// {{*cursor*}}
{{*end*}}