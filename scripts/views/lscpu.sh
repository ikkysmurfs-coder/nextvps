nv_view_lscpu() {
    model=$(awk -F': *' '/^model name/ { print $2; exit }' /proc/cpuinfo)
    nv_title "CPU"
    nv_row Model "$(echo "${model:-Unknown}" | cut -c "1-$(( $(nv_width) - 11 ))")"
    nv_row Arch "$(uname -m)"
    nv_row Cores "$(nv_state cores 1)"
    nv_cpu_usage_meter
    nv_line
}
