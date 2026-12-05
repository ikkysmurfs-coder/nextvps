nv_view_ip() {
    nv_title "NETWORK"
    nv_row Address "$(nv_state address unknown)"
    nv_row Down "$(nv_size "$(nv_traffic 1)")"
    nv_row Up "$(nv_size "$(nv_traffic 9)")"
    nv_line
}
