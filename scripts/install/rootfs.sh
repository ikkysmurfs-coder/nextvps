nv_download_rootfs() {
    arch=$(nv_arch) || { nv_error "Unsupported CPU architecture."; return 1; }
    base="$BASE_URL/$DISTRO_ID/$DISTRO_VERSION"
    if ! curl -fsSL "$base/" | grep -q "$arch"; then
        nv_error "$DISTRO_NAME $DISTRO_VERSION does not support $arch."
        return 1
    fi
    url="$base/$arch/default/"
    build=$(curl -fsSL "$url" | sed 's/%3A/:/g' | grep -o '[0-9]\{8\}_[0-9]\{2\}:[0-9]\{2\}/' | sort -r | head -n 1)
    if [ -z "$build" ]; then
        nv_error "Failed to find the latest build."
        return 1
    fi
    nv_info "Downloading rootfs..."
    if ! curl -fL --retry 3 -sS "${url}${build}rootfs.tar.xz" -o "$ROOTFS_DIR/rootfs.tar.xz"; then
        rm -f "$ROOTFS_DIR/rootfs.tar.xz"
        nv_error "Failed to download rootfs."
        return 1
    fi
    nv_info "Extracting rootfs..."
    if ! tar -xf "$ROOTFS_DIR/rootfs.tar.xz" -C "$ROOTFS_DIR"; then
        rm -f "$ROOTFS_DIR/rootfs.tar.xz"
        nv_error "Failed to extract rootfs."
        return 1
    fi
    rm -f "$ROOTFS_DIR/rootfs.tar.xz" "$ROOTFS_DIR/etc/resolv.conf"
    printf 'nameserver 1.1.1.1\nnameserver 1.0.0.1\n' > "$ROOTFS_DIR/etc/resolv.conf"
    mkdir -p "$ROOTFS_DIR/home/container" "$ROOTFS_DIR/root"
}

nv_post_install() {
    [ "$DISTRO_ID" = "archlinux" ] || return 0
    nv_info "Configuring Arch Linux..."
    sed -i '/^#RootDir/s/^#//' "$ROOTFS_DIR/etc/pacman.conf"
    sed -i 's|/var/lib/pacman/|/var/lib/pacman|' "$ROOTFS_DIR/etc/pacman.conf"
    sed -i '/^#DBPath/s/^#//' "$ROOTFS_DIR/etc/pacman.conf"
}
