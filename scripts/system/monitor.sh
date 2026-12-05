nv_monitor() {
    while true; do
        nv_update_memory
        nv_update_cpu
        nv_update_uptime
        sleep 2
    done
}

nv_monitor_disk() {
    while true; do
        nv_update_disk
        sleep 60
    done
}
