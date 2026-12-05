nv_start_tunnel() {
    if [ "$ENABLE_CF_TUNNEL" != "true" ] && [ "$ENABLE_CF_TUNNEL" != "1" ]; then
        echo "disabled" > "$NV_DIR/state/tunnel"
        return 0
    fi
    if [ -z "$CF_TOKEN" ]; then
        echo "notoken" > "$NV_DIR/state/tunnel"
        nv_warn "ENABLE_CF_TUNNEL is true but CF_TOKEN is empty."
        return 0
    fi
    TUNNEL_TOKEN="$CF_TOKEN" /nextvps-bin/cloudflared tunnel --no-autoupdate run > "$NV_DIR/log/tunnel.log" 2>&1 &
    echo "$!" > "$NV_DIR/state/tunnel.pid"
    echo "enabled" > "$NV_DIR/state/tunnel"
}
