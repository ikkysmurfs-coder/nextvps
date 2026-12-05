#!/bin/sh

NV_DIR="/.nextvps"
. "$NV_DIR/core/config.sh"
. "$NV_DIR/ui/format.sh"

seconds=$(nv_state uptime 0)

case "$1" in
    -p|--pretty) echo "up $(nv_duration "$seconds")" ;;
    -s|--since) date -d "@$(( $(date +%s) - seconds ))" '+%Y-%m-%d %H:%M:%S' ;;
    *)
        read -r one five fifteen rest < /proc/loadavg
        echo " $(date '+%H:%M:%S') up $(nv_duration "$seconds"), load average: $one, $five, $fifteen"
        ;;
esac
