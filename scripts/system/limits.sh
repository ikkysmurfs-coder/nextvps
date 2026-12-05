nv_load_limits() {
    config="$HOME/vps.config"
    MEMORY_LIMIT=$(nv_number "$(nv_config "$config" memory_limit)" "$(nv_number "$SERVER_MEMORY")")
    SWAP_LIMIT=$(nv_config "$config" swap_limit)
    CPU_LIMIT=$(nv_number "$(nv_config "$config" cpu_limit)")
    DISK_LIMIT=$(nv_number "$(nv_config "$config" disk_limit)")
    ADDRESS=$(nv_config "$config" internalip)
    PORT=$(nv_config "$config" port)
    echo "$MEMORY_LIMIT" > "$NV_DIR/state/memory_limit"
    echo "$CPU_LIMIT" > "$NV_DIR/state/cpu_limit"
    echo "$DISK_LIMIT" > "$NV_DIR/state/disk_limit"
    echo "${ADDRESS:-${SERVER_IP:-unknown}}:${PORT:-${SERVER_PORT:-?}}" > "$NV_DIR/state/address"
}
