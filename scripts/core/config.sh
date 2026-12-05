nv_config() {
    [ -f "$1" ] || return 0
    awk -F= -v key="$2" '
        { name = $1; gsub(/[ \t\r]/, "", name) }
        name == key { value = substr($0, index($0, "=") + 1); gsub(/[ \t\r]/, "", value); print value; exit }
    ' "$1"
}

nv_number() {
    case "$1" in
        ''|*[!0-9]*) echo "${2:-0}" ;;
        *) echo "$1" ;;
    esac
}

nv_state() {
    value=""
    [ -f "$NV_DIR/state/$1" ] && read -r value < "$NV_DIR/state/$1"
    echo "${value:-$2}"
}
