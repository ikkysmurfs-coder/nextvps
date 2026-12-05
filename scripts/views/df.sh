nv_view_df() {
    total=$(( $(nv_state disk_limit 0) * 1024 ))
    used=$(nv_state disk_used 0)
    total_text="Unlimited"
    free_text="Unlimited"
    if [ "$total" -gt 0 ]; then
        free=$(( total - used ))
        [ "$free" -lt 0 ] && free=0
        total_text=$(nv_size "$total")
        free_text=$(nv_size "$free")
    fi
    nv_title "DISK"
    nv_meter / "$(nv_percent "$used" "$total")" ""
    nv_detail Used "$(nv_size "$used") / $total_text"
    nv_detail Free "$free_text"
    nv_line
}
