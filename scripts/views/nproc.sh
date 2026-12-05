nv_view_nproc() {
    nv_title "CPU"
    nv_row Cores "$(nv_state cores 1)"
    nv_cpu_usage_meter
    nv_line
}
