nv_width() {
    cols=""
    if [ -t 0 ]; then
        cols=$(stty size 2>/dev/null | awk '{ print $2 }')
    fi
    cols=${cols:-$COLUMNS}
    case "$cols" in
        ''|*[!0-9]*|0) cols=36 ;;
    esac
    [ "$cols" -lt 28 ] && cols=28
    [ "$cols" -gt 60 ] && cols=60
    echo "$cols"
}

nv_repeat() {
    count=0
    out=""
    while [ "$count" -lt "$2" ]; do
        out="$out$1"
        count=$((count + 1))
    done
    printf '%s' "$out"
}

nv_line() {
    printf '%b%s%b\n' "$DIM" "$(nv_repeat '─' "$(nv_width)")" "$NC"
}

nv_title() {
    printf ' %b%s%b\n' "$CYAN$BOLD" "$1" "$NC"
}

nv_row() {
    printf '  %b%-8s%b %s\n' "$CYAN" "$1" "$NC" "$2"
}
