#!/bin/sh

NV_DIR="/.nextvps"
. "$NV_DIR/ui/format.sh"

unit=k
for arg in "$@"; do
    case "$arg" in
        -h|--human) unit=h ;;
        -b|--bytes) unit=b ;;
        -m|--mebi) unit=m ;;
        -g|--gibi) unit=g ;;
    esac
done

field() {
    awk -v key="$1:" '$1 == key { print $2 }' /proc/meminfo
}

show() {
    case "$unit" in
        h) nv_size "$1" ;;
        b) echo $(( $1 * 1024 )) ;;
        m) echo $(( $1 / 1024 )) ;;
        g) echo $(( $1 / 1048576 )) ;;
        *) echo "$1" ;;
    esac
}

total=$(field MemTotal)
free=$(field MemFree)
cache=$(field Cached)
shared=$(field Shmem)
available=$(field MemAvailable)
swap_total=$(field SwapTotal)
swap_free=$(field SwapFree)

printf '%-6s %10s %10s %10s %10s %10s %10s\n' '' total used free shared buff/cache available
printf '%-6s %10s %10s %10s %10s %10s %10s\n' Mem: "$(show "$total")" "$(show $(( total - available )))" "$(show "$free")" "$(show "$shared")" "$(show "$cache")" "$(show "$available")"
printf '%-6s %10s %10s %10s\n' Swap: "$(show "$swap_total")" "$(show $(( swap_total - swap_free )))" "$(show "$swap_free")"
