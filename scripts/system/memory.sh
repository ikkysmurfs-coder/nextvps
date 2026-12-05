nv_first_file() {
    for file in "$@"; do
        if [ -r "$file" ]; then
            cat "$file"
            return 0
        fi
    done
    echo 0
}

nv_stat_value() {
    awk -v key="$1" '$1 == key { print $2; found = 1; exit } END { if (!found) print 0 }' "$2" 2>/dev/null || echo 0
}

nv_update_memory() {
    host_total=$(awk '/^MemTotal:/ { print $2 }' /proc/meminfo)
    used=$(nv_first_file /sys/fs/cgroup/memory.current /sys/fs/cgroup/memory/memory.usage_in_bytes)
    stat=/sys/fs/cgroup/memory.stat
    inactive_key=inactive_file
    shmem_key=shmem
    if [ ! -r "$stat" ]; then
        stat=/sys/fs/cgroup/memory/memory.stat
        inactive_key=total_inactive_file
        shmem_key=total_shmem
    fi
    inactive=$(nv_stat_value "$inactive_key" "$stat")
    shmem=$(nv_stat_value "$shmem_key" "$stat")
    swap_used=$(nv_first_file /sys/fs/cgroup/memory.swap.current)
    case "$SWAP_LIMIT" in
        -1) swap_total=$(awk '/^SwapTotal:/ { print $2 }' /proc/meminfo) ;;
        *) swap_total=$(( $(nv_number "$SWAP_LIMIT") * 1024 )) ;;
    esac
    awk -v limit="$MEMORY_LIMIT" -v host="$host_total" -v used="$used" -v inactive="$inactive" \
        -v shmem="$shmem" -v swap_total="$swap_total" -v swap_used="$swap_used" '
        function line(name, value) { if (value < 0) value = 0; printf "%-16s%12.0f kB\n", name ":", value }
        BEGIN {
            total = limit > 0 ? limit * 1024 : host
            used /= 1024; inactive /= 1024; shmem /= 1024; swap_used /= 1024
            if (used > total) used = total
            if (inactive > used) inactive = used
            if (swap_used > swap_total) swap_used = swap_total
            line("MemTotal", total)
            line("MemFree", total - used)
            line("MemAvailable", total - used + inactive)
            line("Buffers", 0)
            line("Cached", inactive)
            line("SwapCached", 0)
            line("Shmem", shmem)
            line("SReclaimable", 0)
            line("SwapTotal", swap_total)
            line("SwapFree", swap_total - swap_used)
        }' > "$NV_DIR/state/meminfo.tmp"
    cat "$NV_DIR/state/meminfo.tmp" > "$NV_DIR/proc/meminfo"
}
