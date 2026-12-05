nv_restore() {
    if ! command -v tar > /dev/null 2>&1; then
        nv_error "tar is not installed."
        return 1
    fi
    name="${1#/}"
    if [ -z "$name" ]; then
        nv_error "Usage: restore <backup_file>"
        return 1
    fi
    if [ ! -f "/$name" ]; then
        nv_error "Backup file not found: $name"
        return 1
    fi
    nv_info "Starting restore..."
    if tar --numeric-owner -xzf "/$name" -C / --exclude="$name" > /dev/null 2>&1; then
        nv_success "Backup restored from $name"
    else
        nv_warn "Restore finished with errors."
    fi
}
