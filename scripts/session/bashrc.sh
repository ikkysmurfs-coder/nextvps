[ -r /etc/profile ] && . /etc/profile
[ -r "$HOME/.bashrc" ] && . "$HOME/.bashrc"

. "$NV_DIR/session/load.sh"

PS1='\[\e[0;32m\]root@nextvps\[\e[0m\]:\[\e[0;31m\]\w\[\e[0m\]# '
