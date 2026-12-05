nv_view_uname() {
    nv_title "SYSTEM"
    nv_row OS "$(nv_os_name)"
    nv_row Kernel "$(uname -r | cut -c "1-$(( $(nv_width) - 18 ))") (host)"
    nv_row Arch "$(uname -m)"
    nv_row Host "$NV_HOSTNAME"
    nv_line
}
