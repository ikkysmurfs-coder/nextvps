nv_meter() {
    size=$(( $(nv_width) - 26 ))
    [ "$size" -lt 6 ] && size=6
    [ "$size" -gt 24 ] && size=24
    percent=$2
    [ "$percent" -gt 100 ] && percent=100
    filled=$(( percent * size / 100 ))
    color=$GREEN
    [ "$percent" -ge 60 ] && color=$YELLOW
    [ "$percent" -ge 85 ] && color=$RED
    printf '  %b%-5s%b %b%s%b%s%b %3s%%  %s\n' "$CYAN" "$1" "$NC" "$color" "$(nv_repeat '█' "$filled")" "$DIM" "$(nv_repeat '░' $(( size - filled )))" "$NC" "$2" "$3"
}

nv_percent() {
    if [ "$2" -gt 0 ]; then
        echo $(( $1 * 100 / $2 ))
    else
        echo 0
    fi
}

nv_meminfo() {
    awk -v key="$1:" '$1 == key { print $2 }' /proc/meminfo
}

nv_os_name() {
    name=$(sed -n 's/^PRETTY_NAME=//p' /etc/os-release 2>/dev/null | tr -d '"')
    echo "${name:-Linux}"
}

nv_process_count() {
    set -- /proc/[0-9]*
    echo "$#"
}

nv_pid_alive() {
    pid=$(nv_state "$1" "")
    [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null
}

nv_service() {
    case "$2" in
        online) printf '  %b%-8s%b %b●%b Online %s\n' "$CYAN" "$1" "$NC" "$GREEN" "$NC" "$3" ;;
        warn) printf '  %b%-8s%b %b●%b %s\n' "$CYAN" "$1" "$NC" "$YELLOW" "$NC" "$3" ;;
        down) printf '  %b%-8s%b %b●%b %s\n' "$CYAN" "$1" "$NC" "$RED" "$NC" "$3" ;;
        *) printf '  %b%-8s%b ○ Disabled\n' "$CYAN" "$1" "$NC" ;;
    esac
}

nv_ssh_status() {
    case "$(nv_state ssh disabled)" in
        enabled)
            if nv_pid_alive ssh.pid; then
                nv_service SSH online ":$(nv_state ssh.port 2222)"
            else
                nv_service SSH down "Failed, check log"
            fi
            ;;
        nopassword) nv_service SSH warn "Set SSH_PASSWORD" ;;
        *) nv_service SSH disabled ;;
    esac
}

nv_tunnel_status() {
    case "$(nv_state tunnel disabled)" in
        enabled)
            if ! nv_pid_alive tunnel.pid; then
                nv_service Tunnel down "Failed, check log"
            elif grep -q 'Registered tunnel connection' "$NV_DIR/log/tunnel.log" 2>/dev/null; then
                nv_service Tunnel online ""
            else
                nv_service Tunnel warn "Connecting"
            fi
            ;;
        notoken) nv_service Tunnel warn "Set CF_TOKEN" ;;
        *) nv_service Tunnel disabled ;;
    esac
}

nv_system_section() {
    read -r seconds rest < /proc/uptime
    nv_title "SYSTEM"
    nv_row OS "$(nv_os_name)"
    nv_row Arch "$(uname -m)"
    nv_row Uptime "$(nv_duration "${seconds%.*}")"
    nv_row Time "$(date '+%H:%M') $(nv_state timezone UTC)"
    nv_line
}

nv_resource_section() {
    cores=$(nv_state cores 1)
    cpu=$(nv_state cpu_percent 0)
    total=$(nv_meminfo MemTotal)
    used=$(( total - $(nv_meminfo MemAvailable) ))
    swap_total=$(nv_meminfo SwapTotal)
    swap_used=$(( swap_total - $(nv_meminfo SwapFree) ))
    disk_total=$(( $(nv_state disk_limit 0) * 1024 ))
    disk_used=$(nv_state disk_used 0)
    disk_text="$(nv_size "$disk_used")/$(nv_size "$disk_total")"
    [ "$disk_total" -gt 0 ] || disk_text="$(nv_size "$disk_used")/Unlimited"
    nv_title "RESOURCES"
    nv_meter CPU "$cpu" "$cores Cores"
    nv_meter RAM "$(nv_percent "$used" "$total")" "$(nv_size "$used")/$(nv_size "$total")"
    nv_meter SWAP "$(nv_percent "$swap_used" "$swap_total")" "$(nv_size "$swap_used")/$(nv_size "$swap_total")"
    nv_meter DISK "$(nv_percent "$disk_used" "$disk_total")" "$disk_text"
    printf '  %bProcs%b %s\n' "$CYAN" "$NC" "$(nv_process_count)"
    nv_line
}

nv_network_section() {
    nv_title "NETWORK"
    nv_row Address "$(nv_state address unknown)"
    nv_row Traffic "↓ $(nv_size "$(nv_traffic 1)")  ↑ $(nv_size "$(nv_traffic 9)")"
    nv_ssh_status
    nv_tunnel_status
    nv_line
}

nv_footer() {
    printf '  %bTG%b  @ikykalcer\n' "$CYAN" "$NC"
    printf '  %bGH%b  github.com/ikkysmurfs-coder\n' "$CYAN" "$NC"
    printf "  Type 'help' or 'credits'\n"
    nv_line
}

nv_dashboard() {
    nv_banner
    nv_system_section
    nv_resource_section
    nv_network_section
}
