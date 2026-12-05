nv_compact() {
    [ -t 1 ] || return 1
    given=$1
    shift
    for allowed in "$@"; do
        [ "$given" = "$allowed" ] && return 0
    done
    return 1
}

free() { if nv_compact "$*" "" "-h"; then nv_view_free; else command free "$@"; fi; }
df() { if nv_compact "$*" "" "-h"; then nv_view_df; else command df "$@"; fi; }
nproc() { if nv_compact "$*" ""; then nv_view_nproc; else command nproc "$@"; fi; }
uptime() { if nv_compact "$*" ""; then nv_view_uptime; else command uptime "$@"; fi; }
ps() { if nv_compact "$*" "" "aux"; then nv_view_ps; else command ps "$@"; fi; }
lscpu() { if nv_compact "$*" ""; then nv_view_lscpu; else command lscpu "$@"; fi; }
uname() { if nv_compact "$*" "-a"; then nv_view_uname; else command uname "$@"; fi; }
ip() { if nv_compact "$*" "a"; then nv_view_ip; else command ip "$@"; fi; }
lsblk() { if nv_compact "$*" ""; then nv_view_lsblk; else command lsblk "$@"; fi; }
