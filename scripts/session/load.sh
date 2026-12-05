unalias help status credits backup restore reinstall cls free df nproc uptime ps lscpu uname ip lsblk 2>/dev/null

for part in core/colors core/log core/env core/config system/network \
    ui/format ui/layout ui/banner ui/dashboard ui/help ui/credits ui/status \
    views/common views/free views/df views/nproc views/uptime views/ps \
    views/lscpu views/uname views/ip views/lsblk \
    commands/backup commands/restore \
    session/commands session/views; do
    . "$NV_DIR/$part.sh"
done

export HOSTNAME="$NV_HOSTNAME"

sleep 1
nv_dashboard
nv_footer
