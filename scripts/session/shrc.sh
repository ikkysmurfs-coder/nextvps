[ -r /etc/profile ] && . /etc/profile
unset ENV

. "$NV_DIR/session/load.sh"

PS1='root@nextvps:$PWD# '
