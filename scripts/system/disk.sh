nv_update_disk() {
    used=$(du -sk "$HOME" 2>/dev/null | awk '{ print $1 }')
    [ -n "$used" ] && echo "$used" > "$NV_DIR/state/disk_used"
}
