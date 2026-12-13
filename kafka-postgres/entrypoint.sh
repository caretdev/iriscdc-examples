#!/bin/bash
# web gateway daemon and nginx next to IRIS, then IRIS itself
(cd /opt/webgateway/bin && ./CSPnsd -s)
/opt/nginx/sbin/nginx -c /opt/nginx/conf/nginx.conf
exec /iris-main "$@"
