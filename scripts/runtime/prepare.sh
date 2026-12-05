nv_prepare() {
    rm -rf "$NV_DIR"
    mkdir -p "$NV_DIR/bin" "$NV_DIR/log" "$NV_DIR/proc" "$NV_DIR/state"
    cp -R "$NV_SRC/." "$NV_DIR/"
    cp /nextvps-bin/ssh-server "$NV_DIR/bin/ssh-server"
    chmod 755 "$NV_DIR/bin/ssh-server"
}
