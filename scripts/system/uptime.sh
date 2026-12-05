nv_update_uptime() {
    seconds=$(( $(date +%s) - START_TIME ))
    echo "$seconds" > "$NV_DIR/state/uptime"
}
