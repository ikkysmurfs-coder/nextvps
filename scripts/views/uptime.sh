nv_view_uptime() {
    nv_title "UPTIME"
    nv_row Up "$(nv_duration "$(nv_state uptime 0)")"
    nv_row Time "$(date '+%H:%M') $(nv_state timezone UTC)"
    nv_row Load "$(nv_load_average)"
    nv_line
}
