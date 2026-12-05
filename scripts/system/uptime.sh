nv_update_uptime() {
    seconds=$(( $(date +%s) - START_TIME ))
    echo "$seconds.00 $seconds.00" > "$NV_DIR/proc/uptime"
}
