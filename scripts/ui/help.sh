nv_help_row() {
    printf '  %b%-15s%b %s\n' "$YELLOW" "$1" "$NC" "$2"
}

nv_help() {
    nv_line
    nv_title "COMMANDS"
    nv_help_row "help" "Show commands"
    nv_help_row "status" "Server status"
    nv_help_row "history" "Command history"
    nv_help_row "backup" "Create backup"
    nv_help_row "restore <file>" "Restore backup"
    [ "$NV_SESSION" = "ssh" ] || nv_help_row "reinstall" "Reinstall OS"
    nv_help_row "credits" "Show credits"
    nv_help_row "clear, cls" "Clear screen"
    if [ "$NV_SESSION" = "ssh" ]; then
        nv_help_row "exit" "Disconnect SSH"
    else
        nv_help_row "exit" "Stop server"
    fi
    nv_line
    nv_title "SYSTEM VIEWS"
    nv_help_row "free, df" "Memory, disk"
    nv_help_row "nproc, lscpu" "CPU"
    nv_help_row "uptime, ps" "Load, processes"
    nv_help_row "uname -a" "System"
    nv_help_row "ip a, lsblk" "Network, storage"
    nv_help_row "command <cmd>" "Original output"
    nv_line
}
