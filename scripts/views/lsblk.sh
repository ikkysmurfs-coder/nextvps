nv_view_lsblk() {
    total=$(( $(nv_state disk_limit 0) * 1024 ))
    total_text="Unlimited"
    [ "$total" -gt 0 ] && total_text=$(nv_size "$total")
    nv_title "STORAGE"
    printf '  %b%-8s %-10s %-8s %s%b\n' "$CYAN" NAME SIZE USED MOUNT "$NC"
    printf '  %-8s %-10s %-8s %s\n' nextvps "$total_text" "$(nv_size "$(nv_state disk_used 0)")" /
    nv_line
}
