nv_backup() {
    if ! command -v tar > /dev/null 2>&1; then
        nv_error "tar is not installed."
        return 1
    fi
    backup_file="/backup_$(date +%Y%m%d%H%M%S).tar.gz"
    exclude_file="/tmp/exclude-list.txt"
    mkdir -p /tmp
    cat > "$exclude_file" <<LIST
./${backup_file#/}
./proc
./tmp
./dev
./sys
./run
./vps.config
./.nextvps
./ssh_config.yml
.${exclude_file}
LIST
    nv_info "Starting backup..."
    if (cd / && tar --numeric-owner -czf "$backup_file" -X "$exclude_file" .) > /dev/null 2>&1; then
        nv_success "Backup created at $backup_file"
    else
        nv_warn "Backup finished with errors: $backup_file"
    fi
    rm -f "$exclude_file"
}
