#!/bin/sh

NV_DIR="/.nextvps"
. "$NV_DIR/core/config.sh"
. "$NV_DIR/ui/format.sh"

real_df() {
    for file in /usr/bin/df /bin/df; do
        [ -x "$file" ] && exec "$file" "$@"
    done
    echo "df: not available" >&2
    exit 1
}

unit=k
type=0
for arg in "$@"; do
    case "$arg" in
        --human-readable|--si) unit=h ;;
        --print-type) type=1 ;;
        --portability) ;;
        --*|/dev*|/proc*|/sys*) real_df "$@" ;;
        -*i*) real_df "$@" ;;
        -*)
            case "$arg" in *h*|*H*) unit=h ;; esac
            case "$arg" in *m*) unit=m ;; esac
            case "$arg" in *T*) type=1 ;; esac
            ;;
    esac
done

limit=$(( $(nv_state disk_limit 0) * 1024 ))
used=$(nv_state disk_used 0)
free=0
percent=0
if [ "$limit" -gt 0 ]; then
    free=$(( limit - used ))
    [ "$free" -lt 0 ] && free=0
    percent=$(( used * 100 / limit ))
fi

show() {
    case "$unit" in
        h) nv_size "$1" ;;
        m) echo $(( $1 / 1024 )) ;;
        *) echo "$1" ;;
    esac
}

case "$unit" in
    h) head="Size" ;;
    m) head="1M-blocks" ;;
    *) head="1K-blocks" ;;
esac

total_text=$(show "$limit")
free_text=$(show "$free")
percent_text="$percent%"
if [ "$limit" -eq 0 ]; then
    total_text="Unlimited"
    free_text="Unlimited"
    percent_text="-"
fi

if [ "$type" -eq 1 ]; then
    printf '%-12s %-6s %10s %10s %10s %5s %s\n' Filesystem Type "$head" Used Avail 'Use%' 'Mounted on'
    printf '%-12s %-6s %10s %10s %10s %5s %s\n' nextvps proot "$total_text" "$(show "$used")" "$free_text" "$percent_text" /
else
    printf '%-12s %10s %10s %10s %5s %s\n' Filesystem "$head" Used Avail 'Use%' 'Mounted on'
    printf '%-12s %10s %10s %10s %5s %s\n' nextvps "$total_text" "$(show "$used")" "$free_text" "$percent_text" /
fi
