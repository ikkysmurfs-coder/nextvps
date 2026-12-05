nv_read_choice() {
    read -r choice || exit 130
    [ "$choice" = "exit" ] && exit 130
    return 0
}

nv_valid_choice() {
    case "$1" in
        ''|*[!0-9]*) return 1 ;;
    esac
    [ "$1" -ge 1 ] && [ "$1" -le "$2" ]
}

nv_choose_distro() {
    total=$(nv_distro_count)
    nv_banner
    printf '\n%bSelect a distribution:%b\n\n' "$YELLOW" "$NC"
    echo "$NV_DISTROS" | while IFS=: read -r number name id; do
        printf '  [%s] %s\n' "$number" "$name"
    done
    while true; do
        printf '\n%bEnter a number (1-%s):%b\n' "$YELLOW" "$total" "$NC"
        nv_read_choice
        nv_valid_choice "$choice" "$total" && break
        nv_error "Invalid selection."
    done
    DISTRO_NAME=$(nv_distro_field "$choice" 2)
    DISTRO_ID=$(nv_distro_field "$choice" 3)
}

nv_choose_version() {
    nv_info "Fetching $DISTRO_NAME versions..."
    versions=$(nv_version_list "$DISTRO_ID")
    if [ -z "$versions" ]; then
        nv_error "Failed to fetch versions for $DISTRO_NAME."
        return 1
    fi
    total=$(echo "$versions" | grep -c .)
    if [ "$total" -eq 1 ]; then
        DISTRO_VERSION="$versions"
        return 0
    fi
    index=1
    for version in $versions; do
        printf '  [%s] %s %s\n' "$index" "$DISTRO_NAME" "$(nv_version_label "$DISTRO_ID" "$version")"
        index=$((index + 1))
    done
    printf '  [0] Go back\n'
    while true; do
        printf '\n%bEnter a number (0-%s):%b\n' "$YELLOW" "$total" "$NC"
        nv_read_choice
        [ "$choice" = "0" ] && return 1
        nv_valid_choice "$choice" "$total" && break
        nv_error "Invalid selection."
    done
    DISTRO_VERSION=$(echo "$versions" | sed -n "${choice}p")
}
