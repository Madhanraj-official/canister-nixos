# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : DOCKERFILE FUNCTION Template
# ---------------------------------------------------------

FROM alpine:3.18

RUN apk update && apk add --no-cache bash

// {{*cursor*}}
{{*end*}}