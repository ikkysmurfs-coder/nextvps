help() { nv_help; }
status() { nv_status; }
credits() { nv_credits; }
backup() { nv_backup; }
restore() { nv_restore "$@"; }
cls() { printf '\033c'; }
reinstall() { nv_error "reinstall is only available in the panel console."; return 1; }
