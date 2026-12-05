nv_detail() {
    printf '        %b%-6s%b %s\n' "$CYAN" "$1" "$NC" "$2"
}

nv_cpu_usage_meter() {
    nv_meter Usage "$(nv_state cpu_percent 0)" ""
}

nv_load_average() {
    awk '{ print $1 "  " $2 "  " $3 }' /proc/loadavg
}
