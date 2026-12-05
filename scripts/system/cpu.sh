nv_core_count() {
    host=$(grep -c '^processor' /proc/cpuinfo)
    [ "$host" -gt 0 ] || host=1
    cores=$host
    if [ "$CPU_LIMIT" -gt 0 ]; then
        cores=$(( (CPU_LIMIT + 99) / 100 ))
        [ "$cores" -gt "$host" ] && cores=$host
    fi
    echo "$cores"
}

nv_setup_cpu() {
    CORES=$(nv_core_count)
    echo "$CORES" > "$NV_DIR/state/cores"
    awk -v n="$CORES" 'BEGIN { RS = ""; ORS = "\n\n" } /^processor/ { if (count++ < n) print }' /proc/cpuinfo > "$NV_DIR/proc/cpuinfo"
}

nv_cpu_usage_usec() {
    if [ -r /sys/fs/cgroup/cpu.stat ] && grep -q '^usage_usec' /sys/fs/cgroup/cpu.stat; then
        awk '/^usage_usec/ { print $2 }' /sys/fs/cgroup/cpu.stat
    elif [ -r /sys/fs/cgroup/cpuacct/cpuacct.usage ]; then
        awk '{ printf "%.0f\n", $1 / 1000 }' /sys/fs/cgroup/cpuacct/cpuacct.usage
    else
        echo 0
    fi
}

nv_update_cpu() {
    now_usage=$(nv_cpu_usage_usec)
    now_time=$(date +%s)
    if [ -n "$LAST_TIME" ] && [ "$now_time" -gt "$LAST_TIME" ]; then
        capacity=$(( CORES * 100 ))
        [ "$CPU_LIMIT" -gt 0 ] && [ "$CPU_LIMIT" -lt "$capacity" ] && capacity=$CPU_LIMIT
        awk -v delta="$(( now_usage - LAST_USAGE ))" -v seconds="$(( now_time - LAST_TIME ))" -v capacity="$capacity" '
            BEGIN { p = delta / (seconds * 10000) * 100 / capacity; if (p < 0) p = 0; if (p > 100) p = 100; printf "%.0f\n", p }
        ' > "$NV_DIR/state/cpu_percent"
    fi
    LAST_USAGE=$now_usage
    LAST_TIME=$now_time
}
