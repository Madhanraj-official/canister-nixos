# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : NIM MODULE Template
# ---------------------------------------------------------

import strutils

type {{*struct_name*}} = object
  id: int
  name: string

type {{*class_name*}} = ref object of RootObj

// {{*cursor*}}
{{*end*}}