#!/bin/sh

NV_SRC="/nextvps"
NV_DIR="$HOME/.nextvps"

for part in core/colors core/log core/env core/config \
    services/timezone services/tunnel \
    system/limits system/memory system/cpu system/disk system/uptime system/monitor system/wrappers \
    runtime/prepare runtime/proot; do
    . "$NV_SRC/$part.sh"
done

echo "Starting NextVps..."

START_TIME=$(date +%s)

nv_prepare
nv_load_limits
nv_setup_timezone
nv_setup_cpu
nv_install_wrappers

: > "$NV_DIR/proc/meminfo"
nv_update_memory
nv_update_cpu
nv_update_uptime

nv_monitor > /dev/null 2>&1 &
nv_monitor_disk > /dev/null 2>&1 &
nv_start_tunnel

unset CF_TOKEN
unset TZ

nv_exec_proot
