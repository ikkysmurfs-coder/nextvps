#!/bin/sh

export NV_DIR="/.nextvps"
export NV_SESSION="ssh"
export HOME="/home/container"
export USER="root"
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
export LANG="${LANG:-C.UTF-8}"
export TERM="${TERM:-xterm}"

cd "$HOME" 2>/dev/null || cd /

if [ -x /bin/bash ] || [ -x /usr/bin/bash ]; then
    export SHELL="/bin/bash"
    exec bash --rcfile "$NV_DIR/session/bashrc.sh" -i
fi

export SHELL="/bin/sh"
export ENV="$NV_DIR/session/shrc.sh"
exec /bin/sh -i
