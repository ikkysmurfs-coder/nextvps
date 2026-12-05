HISTORY_FILE="${HOME}/.custom_shell_history"
MAX_HISTORY=1000

nv_save_history() {
    [ -n "$1" ] && [ "$1" != "exit" ] || return 0
    printf '%s\n' "$1" >> "$HISTORY_FILE"
    tail -n "$MAX_HISTORY" "$HISTORY_FILE" > "$HISTORY_FILE.tmp" && mv "$HISTORY_FILE.tmp" "$HISTORY_FILE"
}

nv_show_history() {
    [ -f "$HISTORY_FILE" ] && cat "$HISTORY_FILE"
}
