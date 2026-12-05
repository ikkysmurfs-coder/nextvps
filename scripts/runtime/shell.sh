nv_prompt() {
    case "$PWD" in
        "$HOME"*) dir="~${PWD#"$HOME"}" ;;
        *) dir="$PWD" ;;
    esac
    printf '\n%broot@%s%b:%b%s%b# \n' "$GREEN" "$NV_HOSTNAME" "$NC" "$RED" "$dir" "$NC"
}

nv_execute() {
    nv_save_history "$1"
    case "$1" in
        "") ;;
        free|"free -h") nv_view_free ;;
        df|"df -h") nv_view_df ;;
        nproc) nv_view_nproc ;;
        uptime) nv_view_uptime ;;
        ps|"ps aux") nv_view_ps ;;
        lscpu) nv_view_lscpu ;;
        "uname -a") nv_view_uname ;;
        "ip a") nv_view_ip ;;
        lsblk) nv_view_lsblk ;;
        clear|cls) printf '\033c' ;;
        exit) nv_info "Session ended. Goodbye!"; exit 0 ;;
        help) nv_help ;;
        status) nv_status ;;
        credits) nv_credits ;;
        history) nv_show_history ;;
        backup) nv_backup ;;
        restore) nv_restore ;;
        "restore "*) nv_restore "${1#restore }" ;;
        reinstall) nv_reinstall ;;
        sudo|"sudo "*|su|"su "*) nv_error "You are already running as root." ;;
        *) eval "$1" ;;
    esac
}

nv_shell() {
    touch "$HISTORY_FILE"
    trap 'nv_info "Session ended. Goodbye!"; exit 0' TERM
    trap 'printf "\n"' INT
    while true; do
        nv_prompt
        read -r NV_COMMAND
        status=$?
        if [ "$status" -ne 0 ]; then
            [ "$status" -gt 128 ] && continue
            exit 0
        fi
        nv_execute "$NV_COMMAND"
    done
}
