nv_yaml_quote() {
    printf "'%s'" "$(printf '%s' "$1" | sed "s/'/''/g")"
}

nv_start_ssh() {
    if [ "${SSH_ENABLE:-true}" != "true" ] && [ "$SSH_ENABLE" != "1" ]; then
        echo "disabled" > "$NV_DIR/state/ssh"
        return 0
    fi
    if [ -z "$SSH_PASSWORD" ]; then
        echo "nopassword" > "$NV_DIR/state/ssh"
        return 0
    fi
    port=$(nv_number "$SSH_PORT" 2222)
    echo "$port" > "$NV_DIR/state/ssh.port"
    (
        umask 077
        {
            echo "ssh:"
            echo "  port: \"$port\""
            echo "  user: $(nv_yaml_quote "${SSH_USER:-root}")"
            echo "  password: $(nv_yaml_quote "$SSH_PASSWORD")"
            echo "sftp:"
            echo "  enable: true"
        } > /ssh_config.yml
    )
    tail -f /dev/null | HOME=/root "$NV_DIR/bin/ssh-server" > "$NV_DIR/log/ssh.log" 2>&1 &
    echo "$!" > "$NV_DIR/state/ssh.pid"
    echo "enabled" > "$NV_DIR/state/ssh"
}
