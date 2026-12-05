#!/bin/sh

sleep 2
cd /home/container || exit 1

INTERNAL_IP="$(ip route get 1 2>/dev/null | awk '{print $NF; exit}')"
export INTERNAL_IP

if [ ! -e "$HOME/.installed" ]; then
    /usr/local/bin/proot \
        --rootfs="/" \
        -0 -w "/root" \
        -b /dev -b /sys -b /proc \
        --kill-on-exit \
        /bin/sh /nextvps/install/main.sh
    status=$?
    [ "$status" -eq 130 ] && exit 0
    [ "$status" -ne 0 ] && exit 1
fi

exec /bin/sh /nextvps/runtime/start.sh
