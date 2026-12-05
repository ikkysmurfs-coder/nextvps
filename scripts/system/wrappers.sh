nv_install_wrapper() {
    target="$HOME/usr/local/bin/$1"
    if [ -e "$target" ] || [ -L "$target" ]; then
        grep -q '/.nextvps/wrappers/' "$target" 2>/dev/null || return 0
    fi
    mkdir -p "$HOME/usr/local/bin"
    printf '#!/bin/sh\nexec /bin/sh /.nextvps/wrappers/%s.sh "$@"\n' "$1" > "$target"
    chmod 755 "$target"
}

nv_has_procps_free() {
    for file in "$HOME/usr/bin/free" "$HOME/bin/free"; do
        [ -f "$file" ] && [ ! -L "$file" ] && return 0
    done
    return 1
}

nv_install_wrappers() {
    nv_install_wrapper df
    nv_install_wrapper nproc
    nv_install_wrapper uptime
    nv_has_procps_free || nv_install_wrapper free
}
