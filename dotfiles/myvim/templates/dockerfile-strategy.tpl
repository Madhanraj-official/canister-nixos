# ---------------------------------------------------------
# File        : {{*file_name*}}
# Author      : {{*author*}}
# Email       : {{*email*}}
# Date        : {{*date*}}
# Description : DOCKERFILE STRATEGY Template
# ---------------------------------------------------------

FROM alpine:3.18

RUN apk update && apk add --no-cache bash

ENV USER_NAME=app_user

// {{*cursor*}}
{{*end*}}