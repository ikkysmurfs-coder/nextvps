nv_setup_timezone() {
    zone="${TIMEZONE:-Asia/Jakarta}"
    case "$zone" in
        *..*|/*) zone="UTC" ;;
    esac
    if [ ! -f "/usr/share/zoneinfo/$zone" ]; then
        nv_warn "Unknown timezone '$zone', using UTC."
        zone="UTC"
    fi
    mkdir -p "$HOME/etc"
    rm -f "$HOME/etc/localtime"
    cp -L "/usr/share/zoneinfo/$zone" "$HOME/etc/localtime"
    echo "$zone" > "$HOME/etc/timezone"
    echo "$zone" > "$NV_DIR/state/timezone"
}
