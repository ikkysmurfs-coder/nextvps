#!/bin/sh

NV_DIR="/.nextvps"

for part in core/colors core/log core/env core/config \
    services/ssh system/network \
    ui/format ui/layout ui/banner ui/dashboard ui/help ui/credits ui/status \
    views/common views/free views/df views/nproc views/uptime views/ps \
    views/lscpu views/uname views/ip views/lsblk \
    commands/history commands/backup commands/restore commands/reinstall \
    runtime/shell; do
    . "$NV_DIR/$part.sh"
done

export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
export HOSTNAME="$NV_HOSTNAME"

if [ ! -s /etc/resolv.conf ]; then
    printf 'nameserver 1.1.1.1\nnameserver 1.0.0.1\n' > /etc/resolv.conf
fi

if [ ! -e /autorun.sh ]; then
    touch /autorun.sh
    chmod +x /autorun.sh
fi

mkdir -p /root
nv_start_ssh
unset SSH_PASSWORD
sleep 2

printf '\033c'
nv_dashboard
nv_footer

sh /autorun.sh

nv_shell
