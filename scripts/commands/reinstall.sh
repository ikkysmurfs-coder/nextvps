nv_reinstall() {
    if [ ! -f /.installed ] || [ ! -d /.nextvps ]; then
        nv_error "Reinstall is only available inside the server."
        return 1
    fi
    nv_info "Reinstalling the OS..."
    find / -mindepth 1 -xdev -delete > /dev/null 2>&1
    echo "Done. Start the server again to choose a distribution."
    exit 0
}
