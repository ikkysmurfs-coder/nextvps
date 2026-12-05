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
    nv_help_row "reinstall" "Reinstall OS"
    nv_help_row "credits" "Show credits"
    nv_help_row "clear, cls" "Clear screen"
    nv_help_row "exit" "Stop server"
    nv_line
}
