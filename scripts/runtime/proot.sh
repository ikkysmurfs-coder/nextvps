nv_exec_proot() {
    exec /usr/local/bin/proot \
        --rootfs="$HOME" \
        -0 -w "$HOME" \
        -b /dev -b /sys -b /proc \
        -b "$NV_DIR/proc/meminfo:/proc/meminfo" \
        -b "$NV_DIR/proc/cpuinfo:/proc/cpuinfo" \
        -b "$NV_DIR/proc/uptime:/proc/uptime" \
        --kill-on-exit \
        /bin/sh /.nextvps/runtime/init.sh
}
