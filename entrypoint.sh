#!/bin/sh
if [ -n "$INSTANCE_LABEL" ]; then
  sed -i "s/const INSTANCE_LABEL = \".*\";/const INSTANCE_LABEL = \"${INSTANCE_LABEL}\";/" /usr/share/nginx/html/index.html
fi
