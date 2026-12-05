nv_status() {
    nv_dashboard
    if command -v ps > /dev/null 2>&1; then
        nv_title "TOP PROCESSES"
        { ps -eo pid,pcpu,pmem,comm --sort=-pmem 2>/dev/null || ps; } | head -n 6 | cut -c "1-$(nv_width)"
        nv_line
    fi
}
