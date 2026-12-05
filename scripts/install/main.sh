#!/bin/sh

NV_SRC="/nextvps"
ROOTFS_DIR="/home/container"
BASE_URL="https://images.linuxcontainers.org/images"
DISTRO_MAP_URL="https://distromap.ysdragon.tech"

. "$NV_SRC/core/colors.sh"
. "$NV_SRC/core/log.sh"
. "$NV_SRC/core/env.sh"
. "$NV_SRC/ui/layout.sh"
. "$NV_SRC/ui/banner.sh"
. "$NV_SRC/install/distro.sh"
. "$NV_SRC/install/menu.sh"
. "$NV_SRC/install/rootfs.sh"

echo "Starting NextVps installer..."

if ! curl -s -m 20 --head "$BASE_URL/" > /dev/null; then
    nv_error "Unable to connect to $BASE_URL."
    exit 1
fi

while true; do
    nv_choose_distro
    nv_choose_version && break
    sleep 1
done

nv_info "Installing $DISTRO_NAME $(nv_version_label "$DISTRO_ID" "$DISTRO_VERSION")..."
nv_download_rootfs || exit 1
nv_post_install
touch "$ROOTFS_DIR/.installed"
nv_success "Installation complete."
