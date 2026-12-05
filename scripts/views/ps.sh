nv_ps_native() {
    ps -eo pid=,pcpu=,pmem=,comm= --sort=-pcpu 2>/dev/null
}

nv_ps_proc() {
    total=$(nv_meminfo MemTotal)
    for dir in /proc/[0-9]*; do
        awk -v pid="${dir#/proc/}" -v total="$total" '
            /^Name:/ { name = $2 }
            /^VmRSS:/ { rss = $2 }
            END { if (name != "") printf "%s - %.1f %s\n", pid, (total > 0 ? rss * 100 / total : 0), name }
        ' "$dir/status" 2>/dev/null
    done | sort -k3 -rn
}

nv_view_ps() {
    rows=$(nv_ps_native)
    [ -n "$rows" ] || rows=$(nv_ps_proc)
    printf ' %b%-24s%b %s\n' "$CYAN$BOLD" "PROCESSES" "$NC" "$(nv_process_count)"
    printf '  %b%-6s %5s %5s  %s%b\n' "$CYAN" PID 'CPU%' 'MEM%' NAME "$NC"
    echo "$rows" | awk '$4 != "ps"' | head -n 10 | awk -v width="$(( $(nv_width) - 22 ))" '
        { name = $4; for (i = 5; i <= NF; i++) name = name " " $i; printf "  %-6s %5s %5s  %s\n", $1, $2, $3, substr(name, 1, width) }
    '
    nv_line
}
