nv_view_free() {
    total=$(nv_meminfo MemTotal)
    available=$(nv_meminfo MemAvailable)
    used=$(( total - available ))
    swap_total=$(nv_meminfo SwapTotal)
    swap_used=$(( swap_total - $(nv_meminfo SwapFree) ))
    nv_title "MEMORY"
    nv_meter RAM "$(nv_percent "$used" "$total")" ""
    nv_detail Used "$(nv_size "$used") / $(nv_size "$total")"
    nv_detail Free "$(nv_size "$available")"
    nv_detail Cache "$(nv_size "$(nv_meminfo Cached)")"
    nv_meter SWAP "$(nv_percent "$swap_used" "$swap_total")" ""
    nv_detail Used "$(nv_size "$swap_used") / $(nv_size "$swap_total")"
    nv_line
}
