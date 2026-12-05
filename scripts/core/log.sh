nv_log() {
    printf '%b[%s]%b %s\n' "$3" "$1" "$NC" "$2"
}

nv_info() { nv_log "INFO" "$1" "$YELLOW"; }
nv_success() { nv_log "SUCCESS" "$1" "$GREEN"; }
nv_warn() { nv_log "WARNING" "$1" "$YELLOW"; }
nv_error() { nv_log "ERROR" "$1" "$RED"; }
