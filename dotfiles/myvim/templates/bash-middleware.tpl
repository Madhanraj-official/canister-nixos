# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : BASH MIDDLEWARE Template
# ---------------------------------------------------------

#!/usr/bin/env bash
set -euo pipefail

add() { echo $(($1 + $2)); }

declare -A user=([id]=1)

// {{*cursor*}}
{{*end*}}